/*
 * Copyright (c) 2023 Actions Semiconductor Co., Ltd
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#include "lemusic.h"

#ifdef CONFIG_ACT_EVENT
#include <app_act_event_id.h>
#include <logging/log_core.h>
LOG_MODULE_DECLARE(main, CONFIG_ACT_EVENT_APP_COMPILE_LEVEL);
#endif

#define RELAY_DISABLED	1

static int lemusic_stream_start(void);

static int lemusic_sync_volume(void)
{
	int value;

	SYS_LOG_INF("\n");

	value = system_volume_get(AUDIO_STREAM_LE_AUDIO);
	if (value < 0) {
		SYS_LOG_ERR("volume: %d\n", value);
		return -EINVAL;
	}

	bt_manager_volume_client_set((value*255)/audio_policy_get_volume_level());

	value = audio_system_get_master_mute();
	if (value < 0) {
		SYS_LOG_ERR("mute: %d\n", value);
		return -EINVAL;
	}

	if (value) {
		bt_manager_volume_client_mute();
	} else {
		bt_manager_volume_client_unmute();
	}

	return 0;
}

static void lemusic_tts_restore(struct thread_timer *ttimer, void *expiry_fn_arg)
{
	struct lemusic_slave_device *slave = &lemusic_get_app()->slave;
	struct bt_audio_chan *source_chan = &slave->source_chan;
	struct bt_audio_chan *sink_chan = slave->active_sink_chan;
	int source_state, sink_state;
	struct bt_audio_chan *chan;
	int i;

	// TODO: if active_sink_chan is released but another sink_chan active???
	// TODO: if update active_sink_chan, that will be fine!!!
	/* released or disconnected */
	if (!source_chan->handle && (!sink_chan || !sink_chan->handle)) {
		SYS_LOG_INF("return\n");
		return;
	}

	source_state = bt_manager_audio_stream_state(source_chan->handle,
						     source_chan->id);
	if (sink_chan) {
		sink_state = bt_manager_audio_stream_state(sink_chan->handle,
							   sink_chan->id);
	} else {
		sink_state = 0;
	}

	/* both channels are stopped */
	if (source_state < BT_AUDIO_STREAM_ENABLED &&
	    sink_state < BT_AUDIO_STREAM_ENABLED) {
		SYS_LOG_INF("%d, %d\n", source_state, sink_state);
		return;
	}

	SYS_LOG_INF("\n");

	lemusic_init_capture();
	lemusic_init_playback();

	if (source_state == BT_AUDIO_STREAM_STARTED) {
		lemusic_start_capture();
		slave->bt_source_started = 1;
	}

	/* for each sink channel */
	for (i = 0; i < NUM_OF_SINK_CHAN; i++) {
		chan = &slave->sink_chans[i];
		sink_state = bt_manager_audio_stream_state(chan->handle, chan->id);
		switch (sink_state) {
// TODO: delete BT_AUDIO_STREAM_ENABLED???
// TODO: handle_enable() should take care to fix if tts takes too much time!
// TODO: seems not necessary???
		case BT_AUDIO_STREAM_ENABLED:
			lemusic_start_playback();
			slave->bt_sink_enabled = 1;	// TODO: still need?!
			bt_manager_audio_sink_stream_start_single(chan);
			lemusic_stream_start();
			break;
		case BT_AUDIO_STREAM_STARTED:
			lemusic_start_playback();
			slave->bt_sink_enabled = 1;
			lemusic_stream_start();
			break;
		default:
			break;
		}
	}
}

static void lemusic_tx_start(uint16_t handle, uint8_t id, uint16_t audio_handle)
{
	struct lemusic_slave_device *slave;

	if (!lemusic_get_app()) {
		return;
	}

	slave = &lemusic_get_app()->slave;

	if (slave->adc_to_bt_started) {
		return;
	}

	if (slave->bt_source_started) {
		media_player_trigger_audio_record_start(slave->capture_player);
		slave->adc_to_bt_started = 1;
		//Time sensitive, short log to save time.
		printk("["SYS_LOG_DOMAIN"] trigger record\n");
	}
}

static void lemusic_rx_start(uint16_t handle, uint8_t id, uint16_t audio_handle)
{
	struct lemusic_slave_device *slave;

	if (!lemusic_get_app()) {
		return;
	}

	slave = &lemusic_get_app()->slave;

	if (slave->bt_to_dac_started) {
		return;
	}

	if (slave->bt_sink_enabled) {
		struct audio_track_t * track;
		track = audio_system_get_audio_track_handle(AUDIO_STREAM_LE_AUDIO);
		if(track){
			media_player_audio_track_trigger_callback(track,1);
			slave->bt_to_dac_started = 1;
			//Time sensitive, short log to save time.
			printk("["SYS_LOG_DOMAIN"] trigger track\n");
		}
	}
}

static int lemusic_stream_config_codec(void)
{
#if RELAY_DISABLED
	return 0;
#else
	struct lemusic_master_device *master = &lemusic_get_app()->master;

	/* filter if not ready */
	if (!master->source_chan.handle || !master->codec.format) {
		SYS_LOG_INF("not ready\n");
		return -EINVAL;
	}

	SYS_LOG_INF("\n");

	return bt_manager_audio_stream_config_codec(&master->codec);
#endif
}

static int lemusic_stream_config_qos(void)
{
#if RELAY_DISABLED
	return 0;
#else
	struct lemusic_master_device *master = &lemusic_get_app()->master;

	/* filter if not ready */
	if (!master->qoss.num_of_qos || !master->qoss.interval_m) {
		SYS_LOG_INF("not ready\n");
		return -EINVAL;
	}

	SYS_LOG_INF("\n");

	return bt_manager_audio_stream_config_qos((struct bt_audio_qoss *)&master->qoss);
#endif
}

/* start master's source stream */
static int lemusic_stream_start(void)
{
#if RELAY_DISABLED
	return 0;
#else
	struct lemusic_master_device *master = &lemusic_get_app()->master;
	struct lemusic_slave_device *slave = &lemusic_get_app()->slave;

	if (master->bt_source_pending) {
		SYS_LOG_INF("pending\n");
		master->bt_source_pending_start = 1;
		return 0;
	}

	if (master->bt_source_enabled) {
		SYS_LOG_INF("already\n");
		return 0;
	}

	if (!slave->bt_sink_enabled) {
		SYS_LOG_INF("slave not enabled\n");
		return 0;
	}

	/* skip if not configured */
	if (!master->bt_source_configured) {
		SYS_LOG_INF("bt not configured\n");
		return 0;
	}

	if (master->bt_source_disallowed) {
		SYS_LOG_INF("disallowed\n");
		return 0;
	}

	master->bt_source_pending = 1;
	master->bt_source_pending_start = 1;

	SYS_LOG_INF("0x%x\n", master->audio_contexts);

	return bt_manager_audio_stream_enable_single(&master->source_chan,
					master->audio_contexts);
#endif
}

/* stop master's source stream */
static int lemusic_stream_stop(void)
{
#if RELAY_DISABLED
	return 0;
#else
	struct lemusic_master_device *master = &lemusic_get_app()->master;

	if (master->bt_source_pending) {
		SYS_LOG_INF("pending\n");
		master->bt_source_pending_start = 0;
		return 0;
	}

	if (!master->bt_source_configured || !master->bt_source_enabled) {
		SYS_LOG_INF("bt not enabled\n");
		return 0;
	}

	master->bt_source_pending = 1;
	master->bt_source_pending_start = 0;

	SYS_LOG_INF("\n");

	return bt_manager_audio_stream_disable_single(&master->source_chan);
#endif
}

/* update master's source stream */
static int lemusic_stream_update(void)
{
#if RELAY_DISABLED
	return 0;
#else
	struct lemusic_master_device *master = &lemusic_get_app()->master;

	if (!master->bt_source_enabled) {
		SYS_LOG_INF("bt not enabled\n");
		return 0;
	}

	SYS_LOG_INF("\n");

	return bt_manager_audio_stream_update_single(&master->source_chan,
					master->audio_contexts);
#endif
}

static int lemusic_discover_endpoints(struct bt_audio_endpoints *endps)
{
	struct lemusic_master_device *master = &lemusic_get_app()->master;
	struct bt_audio_endpoint *endp;
	struct bt_audio_codec *codec;
	struct bt_audio_chan *chan;
	uint8_t i, found;

	/* NOTE: only LE master will receive DISCOVER_ENDPOINTS */

	SYS_LOG_INF("%d\n", endps->num_of_endp);

	/* find 1st sink endpoint */
	for (i = 0, found = 0; i < endps->num_of_endp; i++) {
		endp = &endps->endp[i];
		if (endp->dir == BT_AUDIO_DIR_SINK) {
			found = 1;
			break;
		}
	}

	if (found == 0) {
		SYS_LOG_ERR("no sink endpoint");
		return -EINVAL;
	}

	chan = &master->source_chan;
	chan->handle = endps->handle;
	chan->id = endp->id;

	codec = &master->codec;
	codec->handle = endps->handle;
	codec->id = endp->id;
	codec->dir = BT_AUDIO_DIR_SINK;

	SYS_LOG_INF("sink endp: %d\n", chan->id);

	return lemusic_stream_config_codec();
}

static int lemusic_handle_config_codec(struct bt_audio_codec *codec)
{
	struct lemusic_master_device *master = &lemusic_get_app()->master;
	struct bt_audio_codec *store_codec = &master->codec;
	int dir;

	if (bt_manager_audio_get_type(codec->handle) != BT_TYPE_LE) {
		return 0;
	}

	/* NOTE: only slave will receive STREAM_CONFIG_CODEC */

	dir = bt_manager_audio_stream_dir(codec->handle, codec->id);
	if (dir != BT_AUDIO_DIR_SINK) {
		return 0;
	}

	SYS_EVENT_INF(EVENT_LEMUSIC_CONFIG_CODEC,codec->sample_rate,codec->locations);

	store_codec->format = codec->format;
	store_codec->target_latency = codec->target_latency;
	store_codec->target_phy = codec->target_phy;
	store_codec->frame_duration = codec->frame_duration;
	store_codec->blocks = codec->blocks;
	store_codec->sample_rate = codec->sample_rate;
	store_codec->octets = codec->octets;
	store_codec->locations = codec->locations;

	return lemusic_stream_config_codec();
}

static int lemusic_handle_prefer_qos(struct bt_audio_preferred_qos *prefer)
{
	struct lemusic_master_device *master = &lemusic_get_app()->master;
	struct bt_audio_chan *source_chan = &master->source_chan;
	struct bt_audio_qoss_1 *qoss = &master->qoss;
	struct bt_audio_qos *qos = &qoss->qos[0];
	int state;

	/* NOTE: only master will receive STREAM_PREFER_QOS */

	if ((prefer->handle == source_chan->handle) &&
		(prefer->id == source_chan->id)) {
		SYS_LOG_INF("source\n");
	} else {
		return -EINVAL;
	}

	state = bt_manager_audio_stream_state(source_chan->handle,
					source_chan->id);
	if (state != BT_AUDIO_STREAM_CODEC_CONFIGURED) {
		return 0;
	}

	/* filter for duplicate config_qos */
	if (!qoss->interval_m) {
		return 0;
	}

	qoss->num_of_qos = 1;
	qoss->sca = BT_GAP_SCA_UNKNOWN;
	qoss->packing = BT_AUDIO_PACKING_SEQUENTIAL;
	qos->handle = source_chan->handle;
	qos->id_m_to_s = source_chan->id;

	bt_manager_audio_le_vnd_send(prefer->handle, "LEA lemusic", 10);

	return lemusic_stream_config_qos();
}

/* find the existed sink chan */
static struct bt_audio_chan *find_sink_chan(uint16_t handle, uint8_t id)
{
	struct lemusic_slave_device *slave = &lemusic_get_app()->slave;
	struct bt_audio_chan *chan;
	int i;

	for (i = 0; i < NUM_OF_SINK_CHAN; i++) {
		chan = &slave->sink_chans[i];
		if (chan->handle == handle && chan->id == id) {
			return chan;
		}
	}

	return NULL;
}

/* find a new sink chan */
static struct bt_audio_chan *new_sink_chan(uint16_t handle, uint8_t id)
{
	struct lemusic_slave_device *slave = &lemusic_get_app()->slave;
	struct bt_audio_chan *chan;
	int i;

	for (i = 0; i < NUM_OF_SINK_CHAN; i++) {
		chan = &slave->sink_chans[i];
		if (chan->handle == 0 && chan->id == 0) {
			return chan;
		}
	}

	return NULL;
}

static int lemusic_handle_config_qos(struct bt_audio_qos_configured *qos)
{
	struct lemusic_master_device *master = &lemusic_get_app()->master;
	int dir;

	if (bt_manager_audio_get_type(qos->handle) != BT_TYPE_LE) {
		return 0;
	}

	if (qos->handle == master->source_chan.handle &&
		qos->id == master->source_chan.id) {
		master->bt_source_configured = 1;

		SYS_LOG_INF("master\n");

		return lemusic_stream_start();
	}

	/* slave */
	SYS_LOG_INF("slave\n");

	dir = bt_manager_audio_stream_dir(qos->handle, qos->id);
	SYS_EVENT_INF(EVENT_LEMUSIC_CONFIG_QOS,dir,qos->id,qos->latency,qos->rtn);

	if (dir == BT_AUDIO_DIR_SINK) {
		/* set QoS as master */
		master->qoss.framing = qos->framing;
		master->qoss.interval_m = qos->interval;
		master->qoss.delay_m = qos->delay;
		master->qoss.latency_m = qos->latency;
		master->qoss.qos[0].max_sdu_m = qos->max_sdu;
		master->qoss.qos[0].phy_m = qos->phy;
		master->qoss.qos[0].rtn_m = qos->rtn;

		lemusic_stream_config_qos();
	}

	SYS_LOG_INF("handle: %d, id: %d, dir: %d\n", qos->handle,
		qos->id, dir);

	return 0;
}

static int lemusic_handle_enable(struct bt_audio_report *rep)
{
	struct lemusic_master_device *master = &lemusic_get_app()->master;
	struct lemusic_slave_device *slave = &lemusic_get_app()->slave;
	struct bt_audio_chan *source_chan = NULL;
	struct bt_audio_chan *sink_chan = NULL;

	if ((rep->handle == master->source_chan.handle) &&
		(rep->id == master->source_chan.id)) {
		master->bt_source_enabled = 1;

		SYS_LOG_INF("master\n");

		/* master->bt_source_pending is 1 */
		master->bt_source_pending = 0;
		if (!master->bt_source_pending_start) {
			lemusic_stream_stop();
		} else {
			lemusic_sync_volume();
		}
		return 0;
	}

	/* slave */
	SYS_LOG_INF("slave %d %d\n",rep->handle,rep->id);

	int dir = bt_manager_audio_stream_dir(rep->handle, rep->id);
	SYS_EVENT_INF(EVENT_LEMUSIC_ENABLE,dir,rep->handle,rep->id,lemusic_get_app()->tts_playing);

	if (dir == BT_AUDIO_DIR_SINK) {
		sink_chan = find_sink_chan(rep->handle, rep->id);
		if (!sink_chan) {
			sink_chan = new_sink_chan(rep->handle, rep->id);
			if (!sink_chan) {
				SYS_LOG_ERR("no sink chan handle: %d, id: %d\n",
					rep->handle, rep->id);
				return -EINVAL;
			}

			sink_chan->handle = rep->handle;
			sink_chan->id = rep->id;
			slave->num_of_sink_chan++;
			if (!slave->active_sink_chan) {
				slave->active_sink_chan = sink_chan;
				bt_manager_audio_stream_cb_register(sink_chan,
							lemusic_rx_start, NULL);
			}
		}
	} else if (dir == BT_AUDIO_DIR_SOURCE) {
		source_chan = &slave->source_chan;
		if(!source_chan->handle){
			source_chan->handle = rep->handle;
			source_chan->id = rep->id;
			bt_manager_audio_stream_cb_register(source_chan, lemusic_tx_start,
							NULL);
		}
	}

	source_chan = &slave->source_chan;

	if (sink_chan) {
		SYS_LOG_INF("sink 0x%x\n", rep->audio_contexts);
		lemusic_init_playback(); // TODO: slave->num_of_sink_chan
#if 0
		lemusic_init_capture();
#endif
		/* start playback earlier */	// TODO: what if 2 CIS coming?!
		lemusic_start_playback();
		slave->bt_sink_enabled = 1;

		/* initialize audio_contexts and start */
		master->audio_contexts = rep->audio_contexts;
		return lemusic_stream_start();
	}

	if ((rep->handle == source_chan->handle) &&
		(rep->id == source_chan->id)) {
		SYS_LOG_INF("source\n");
		lemusic_init_capture();
#if 0	// TODO: do not init playback
		lemusic_init_playback(1);
#endif
		/* if slave's source stream enabled */
		master->bt_source_disallowed = 1;

		/* filter if master's source channel not configured */
		if (!master->bt_source_configured) {
			SYS_LOG_INF("master not configured\n");
			return 0;
		}

		/* disable master's stream */
		return lemusic_stream_stop();
	}

	return -EINVAL;
}

static int lemusic_handle_update(struct bt_audio_report *rep)
{
	struct lemusic_master_device *master = &lemusic_get_app()->master;
	struct bt_audio_chan *sink_chan;

	if ((rep->handle == master->source_chan.handle) &&
		(rep->id == master->source_chan.id)) {
		SYS_LOG_INF("master\n");
		return 0;
	}

	/* slave */
	SYS_LOG_INF("slave\n");

	if (lemusic_get_app()->tts_playing) {
		SYS_LOG_INF("tts\n");
		return 0;
	}

	sink_chan = find_sink_chan(rep->handle, rep->id);
	if (sink_chan) {
		SYS_LOG_INF("sink\n");

		/* update audio_contexts */
		master->audio_contexts = rep->audio_contexts;
		lemusic_stream_update();
	}

	return 0;
}

static int lemusic_handle_disable(struct bt_audio_report *rep)
{
	struct lemusic_master_device *master = &lemusic_get_app()->master;
	struct lemusic_slave_device *slave = &lemusic_get_app()->slave;
	struct bt_audio_chan *sink_chan;

	if ((rep->handle == master->source_chan.handle) &&
		(rep->id == master->source_chan.id)) {
		SYS_LOG_INF("master\n");

		master->bt_source_enabled = 0;
		return 0;
	}

	sink_chan = find_sink_chan(rep->handle, rep->id);
	if (sink_chan) {
		/* slave */
		SYS_LOG_INF("slave\n");
		SYS_EVENT_INF(EVENT_LEMUSIC_DISABLE,rep->handle,rep->id);

		slave->bt_sink_enabled = 0;
		// TODO: no need to stop actually any more ...
#if 0
		bt_manager_audio_sink_stream_stop_single(&slave->sink_chan);
#endif
		lemusic_stream_stop();
	}

	return 0;
}

static int lemusic_handle_start(struct bt_audio_report *rep)
{
	struct lemusic_master_device *master = &lemusic_get_app()->master;
	struct lemusic_slave_device *slave = &lemusic_get_app()->slave;
	struct bt_audio_chan *source_chan;

	if ((rep->handle == master->source_chan.handle) &&
		(rep->id == master->source_chan.id)) {
		SYS_LOG_INF("master\n");

		master->bt_source_started = 1;
		return 0;
	}

	/* slave */
	SYS_LOG_INF("slave\n");
	SYS_EVENT_INF(EVENT_LEMUSIC_START,rep->handle,rep->id,lemusic_get_app()->tts_playing);

	if (lemusic_get_app()->tts_playing) {
		SYS_LOG_INF("tts\n");
		return 0;
	}

	source_chan = &slave->source_chan;

	if ((rep->handle == source_chan->handle) &&
		(rep->id == source_chan->id)) {
		lemusic_start_capture();
		slave->bt_source_started = 1;
		return 0;
	}

	return 0;
}

static int lemusic_handle_stop(struct bt_audio_report *rep)
{
	struct lemusic_master_device *master = &lemusic_get_app()->master;
	struct lemusic_slave_device *slave = &lemusic_get_app()->slave;
	struct bt_audio_chan *sink_chan;

	if ((rep->handle == master->source_chan.handle) &&
		(rep->id == master->source_chan.id)) {
		SYS_LOG_INF("master\n");

		master->bt_source_started = 0;

		if (master->bt_source_pending) {
			master->bt_source_pending = 0;
			if (master->bt_source_pending_start) {
				lemusic_stream_start();
				return 0;
			}
		}

		/* disconnect master's stream */
		bt_manager_audio_stream_disconnect_single(&master->source_chan);
		return 0;
	}

	if ((rep->handle == slave->source_chan.handle) &&
		(rep->id == slave->source_chan.id)) {
		SYS_LOG_INF("slave source\n");
		SYS_EVENT_INF(EVENT_LEMUSIC_STOP,rep->handle,rep->id);

		slave->bt_source_started = 0;
		lemusic_stop_capture();
		lemusic_exit_capture();
		return 0;
	}

	sink_chan = find_sink_chan(rep->handle, rep->id);
	if (sink_chan) {
		SYS_LOG_INF("slave sink\n");
		SYS_EVENT_INF(EVENT_LEMUSIC_STOP,rep->handle,rep->id);

		lemusic_stop_playback();
		lemusic_exit_playback();

		slave->num_of_sink_chan--;
		sink_chan->handle = 0;
		sink_chan->id = 0;

		if(sink_chan->handle == slave->active_sink_chan->handle
			&& sink_chan->id == slave->active_sink_chan->id)
			slave->active_sink_chan = NULL;
	}

	return 0;
}

static int lemusic_handle_release(struct bt_audio_report *rep)
{
	struct lemusic_master_device *master = &lemusic_get_app()->master;
	struct lemusic_slave_device *slave = &lemusic_get_app()->slave;
	struct bt_audio_chan *sink_chan;

	if ((rep->handle == master->source_chan.handle) &&
		(rep->id == master->source_chan.id)) {
		SYS_LOG_INF("master\n");

		master->bt_source_configured = 0;
		master->bt_source_enabled = 0;
		master->bt_source_started = 0;
		return 0;
	}

	if ((rep->handle == slave->source_chan.handle) &&
		(rep->id == slave->source_chan.id)) {
		SYS_LOG_INF("slave source\n");
		SYS_EVENT_INF(EVENT_LEMUSIC_RELEASE,rep->handle,rep->id);

		slave->bt_source_started = 0;
		lemusic_stop_capture();
		lemusic_exit_capture();
		return 0;
	}

	sink_chan = find_sink_chan(rep->handle, rep->id);
	if (sink_chan) {
		SYS_LOG_INF("slave sink\n");
		SYS_EVENT_INF(EVENT_LEMUSIC_RELEASE,rep->handle,rep->id);

		lemusic_stop_playback();
		lemusic_exit_playback();

		slave->num_of_sink_chan--;
		slave->bt_sink_enabled = 0;
		sink_chan->handle = 0;
		sink_chan->id = 0;

		if(sink_chan->handle == slave->active_sink_chan->handle
			&& sink_chan->id == slave->active_sink_chan->id)
			slave->active_sink_chan = NULL;
	}

	return 0;
}

static int lemusic_restore_codec(struct bt_audio_chan_info *info)
{
	struct lemusic_master_device *master = &lemusic_get_app()->master;
	struct bt_audio_codec *store_codec = &master->codec;

	store_codec->format = info->format;
	store_codec->target_latency = info->target_latency;
	store_codec->target_phy = BT_AUDIO_TARGET_PHY_2M;;
	store_codec->frame_duration = bt_frame_duration_from_ms(info->duration);
	store_codec->blocks = 1;
	store_codec->sample_rate = info->sample;
	store_codec->octets = info->octets;
	store_codec->locations = info->locations;

	return lemusic_stream_config_codec();
}

static int lemusic_restore_qos(struct bt_audio_chan_info *info)
{
	struct lemusic_master_device *master = &lemusic_get_app()->master;

	/* set QoS as master */
	master->qoss.framing = info->framing;
	master->qoss.interval_m = info->interval;
	master->qoss.delay_m = info->delay;
	master->qoss.latency_m = info->max_latency;
	master->qoss.qos[0].max_sdu_m = info->sdu;
	master->qoss.qos[0].phy_m = info->phy;
	master->qoss.qos[0].rtn_m = info->rtn;

	return lemusic_stream_config_qos();
}

static int lemusic_restore_state(struct bt_audio_chan *chan, bool sink)
{
	struct lemusic_master_device *master = &lemusic_get_app()->master;
	struct bt_audio_chan_info info;
	struct bt_audio_report rep;
	int state;
	int ret;

	ret = bt_manager_audio_stream_info(chan, &info);
	if (ret < 0) {
		return ret;
	}

	state = bt_manager_audio_stream_state(chan->handle, chan->id);
	if (state < 0) {
		return ret;
	}

	/* NOTE: restore codec and qos for sink_chan only */

	switch (state) {
	case BT_AUDIO_STREAM_CODEC_CONFIGURED:
		if (!sink) {
			break;
		}
		lemusic_restore_codec(&info);
		break;
	case BT_AUDIO_STREAM_QOS_CONFIGURED:
		if (!sink) {
			break;
		}
		lemusic_restore_codec(&info);
		lemusic_restore_qos(&info);
		break;
	case BT_AUDIO_STREAM_ENABLED:
		rep.handle = chan->handle;
		rep.id = chan->id;
		rep.audio_contexts = info.contexts;
		if (sink) {
			lemusic_restore_codec(&info);
			lemusic_restore_qos(&info);
			master->audio_contexts = info.contexts;
		}
		lemusic_handle_enable(&rep);
		break;
	case BT_AUDIO_STREAM_STARTED:
		rep.handle = chan->handle;
		rep.id = chan->id;
		rep.audio_contexts = info.contexts;
		if (sink) {
			lemusic_restore_codec(&info);
			lemusic_restore_qos(&info);
			master->audio_contexts = info.contexts;
		}

		/* FIXME: sink_chan no need to stream_start again! */
		lemusic_handle_enable(&rep);
		lemusic_handle_start(&rep);
		break;
	default:
		break;
	}

	return 0;
}

static int lemusic_handle_restore(struct bt_audio_chan_restore *res)
{
	struct lemusic_slave_device *slave = &lemusic_get_app()->slave;
	struct bt_audio_chan *chan;
	uint8_t i;
	int dir;
	int state;

	if (!res) {
		SYS_LOG_ERR("NULL");
		return -EINVAL;
	}

	/* NOTICE: res->count should be 0/1/2/3 for now */
	SYS_LOG_INF("count: %d\n", res->count);
	SYS_EVENT_INF(EVENT_LEMUSIC_RESTORE,res->count);

	lemusic_stop_playback();
	lemusic_exit_playback();

	lemusic_stop_capture();
	lemusic_exit_capture();

	memset(slave, 0, sizeof(*slave));

	for (i = 0; i < res->count; i++) {
		chan = &res->chans[i];
		dir = bt_manager_audio_stream_dir(chan->handle, chan->id);
		state = bt_manager_audio_stream_state(chan->handle, chan->id);

		if (dir == BT_AUDIO_DIR_SINK) {
			lemusic_restore_state(chan, true);
		} else if (dir == BT_AUDIO_DIR_SOURCE) {
			lemusic_restore_state(chan, false);
		}

		SYS_LOG_INF("handle: %d, id: %d, dir: %d status %d\n", chan->handle,
			chan->id, dir,state);
	}

	SYS_LOG_INF("done\n");

	return 0;
}

static int leaudio_handle_switch(void)
{
	SYS_LOG_INF(":\n");
	return bt_manager_audio_stream_restore(BT_TYPE_LE);
}
#if 0
static int lemusic_vnd_rx_cb(uint16_t handle, const uint8_t *buf,
				uint16_t len)
{
	int i;

	SYS_LOG_INF("buf: %p, len: %d\n", buf, len);

	for (i = 0; i < len; i++) {
		printk("%c", buf[i]);
	}
	printk("\n");

	return 0;
}
#endif
static int lemusic_handle_connect(uint16_t *handle)
{
#if 0
	if (bt_manager_audio_get_type(*handle) != BT_TYPE_LE) {
		return 0;
	}

	if (bt_manager_audio_get_role(*handle) == BT_ROLE_SLAVE) {
		SYS_LOG_INF("slave\n");

		/* resume master scan if slave connected */
		bt_manager_audio_le_resume_scan();
		return 0;
	}

	SYS_LOG_INF("master\n");

	/* notify playing state */
	if (bt_manager_media_get_status() == BT_STATUS_PLAYING) {
		bt_manager_media_server_play();
	}

	/* for LE Master only */
	SYS_LOG_INF("mtu: %d\n", bt_manager_audio_le_conn_max_len(*handle));
	bt_manager_audio_le_vnd_register_rx_cb(*handle, lemusic_vnd_rx_cb);
#endif
	return 0;
}

static void lemusic_handle_disconnect(uint16_t *handle)
{
	struct lemusic_master_device *master = &lemusic_get_app()->master;
	struct lemusic_slave_device *slave = &lemusic_get_app()->slave;

	if (*handle == master->source_chan.handle) {
		SYS_LOG_INF("master\n");

		master->bt_source_configured = 0;
		master->bt_source_enabled = 0;
		master->bt_source_started = 0;

		master->bt_source_pending = 0;
		master->bt_source_pending_start = 0;

		/* NOTICE: do not reset codec and qos! */
		memset(&master->source_chan, 0, sizeof(struct bt_audio_chan));
		return;
	}

#if 0
	if (*handle == slave->source_chan.handle ||
		*handle == slave->sink_chan.handle) {
#endif	// TODO: active_sink_chan?
	if (*handle == slave->source_chan.handle ||
		(slave->active_sink_chan &&
		*handle == slave->active_sink_chan->handle)) {
		SYS_LOG_INF("slave\n");

		slave->bt_source_started = 0;
		slave->adc_to_bt_started = 0;

		slave->bt_sink_enabled = 0;
		slave->bt_to_dac_started = 0;

		memset(&slave->source_chan, 0, sizeof(struct bt_audio_chan));
		memset(&slave->sink_chans, 0, sizeof(slave->sink_chans));
		// TODO:

		/* pause master scan if slave disconnected */
		bt_manager_audio_le_pause_scan();
	}
}

static int lemusic_handle_audio_disconnect(struct bt_audio_report *rep)
{
#if 0
	struct lemusic_master_device *master = &lemusic_get_app()->master;
	struct lemusic_slave_device *slave = &lemusic_get_app()->slave;

	/* only care about slave */
	if (rep->handle != slave->source_chan.handle &&
		rep->handle != slave->sink_chan.handle) {
		SYS_LOG_INF("not slave\n");
		return 0;
	}

	/* if slave's source stream disconnected */
	if (rep->id == slave->source_chan.id) {
		SYS_LOG_INF("allowed\n");
		master->bt_source_disallowed = 0;
	}

	/* filter if master's source channel not configured */
	if (!master->bt_source_configured) {
		SYS_LOG_INF("master not configured\n");
		return 0;
	}

	SYS_LOG_INF("\n");

	/* disable master's stream */
	return lemusic_stream_stop();
#else
	// TODO: what if one CIS disconnected?
	return 0;
#endif
}

static int lemusic_handle_client_volume(bool up, bool display)
{
	int ret;
	u8_t max;
	u8_t vol;
	u8_t sync_vol;

	ret = system_volume_get(AUDIO_STREAM_LE_AUDIO);
	if (ret < 0) {
		SYS_LOG_ERR("%d\n", ret);
		return -EINVAL;
	}else{
		vol = ret;
	}

	max = audio_policy_get_volume_level();

	if (up) {
		vol += 1;
		if (vol > max) {
			vol = max;
		}
	} else {
		if(vol >= 1){
			vol -= 1;
		}
	}

	sync_vol = vol*255/max;
	SYS_LOG_INF("vol=%d/%d, sync=%d\n", vol, max, sync_vol);
	system_volume_set(AUDIO_STREAM_LE_AUDIO, vol, display);
	bt_manager_volume_client_set(sync_vol);

	return 0;
}

static int lemusic_handle_volume_value(struct bt_volume_report *rep)
{
	struct lemusic_slave_device *slave = &lemusic_get_app()->slave;

	if (!slave->active_sink_chan ||
		rep->handle != slave->active_sink_chan->handle) {
		return 0;
	}

	SYS_LOG_INF("%d\n", rep->value);
	int vol = (rep->value*audio_policy_get_volume_level())/255;
	audio_system_set_stream_volume(AUDIO_STREAM_LE_AUDIO,vol);
	if (slave->playback_player)
		media_player_set_volume(slave->playback_player,vol, vol);

	return bt_manager_volume_client_set(rep->value);
}

static int lemusic_handle_volume_mute(struct bt_volume_report *rep)
{
	struct lemusic_slave_device *slave = &lemusic_get_app()->slave;

	if (!slave->active_sink_chan ||
		rep->handle != slave->active_sink_chan->handle) {
		return 0;
	}

	SYS_LOG_INF("\n");

	audio_system_set_master_mute(1);
	audio_system_set_stream_mute(AUDIO_STREAM_LE_AUDIO, true);

	return bt_manager_volume_client_mute();
}

static int lemusic_handle_volume_unmute(struct bt_volume_report *rep)
{
	struct lemusic_slave_device *slave = &lemusic_get_app()->slave;

	if (!slave->active_sink_chan ||
		rep->handle != slave->active_sink_chan->handle) {
		return 0;
	}

	SYS_LOG_INF("\n");

	audio_system_set_master_mute(0);
	audio_system_set_stream_mute(AUDIO_STREAM_LE_AUDIO, false);

	return bt_manager_volume_client_unmute();
}

static int lemusic_handle_mic_mute(struct bt_mic_report *rep)
{
	SYS_LOG_INF("\n");

	audio_system_mute_microphone(1);

	return 0;
}

static int lemusic_handle_mic_unmute(struct bt_mic_report *rep)
{
	SYS_LOG_INF("\n");

	audio_system_mute_microphone(0);

	return 0;
}

static int lemusic_disconnect_conn(void)
{
	struct lemusic_master_device *master = &lemusic_get_app()->master;

	SYS_LOG_INF("\n");

	if (master->source_chan.handle) {
		bt_manager_audio_conn_disconnect(master->source_chan.handle);
	}

	return 0;
}

void lemusic_bt_event_proc(struct app_msg *msg)
{
	SYS_LOG_INF("cmd: %d\n", msg->cmd);

	switch (msg->cmd) {
	case BT_CONNECTED:
		lemusic_handle_connect(msg->ptr);
		break;
	case BT_DISCONNECTED:
		lemusic_handle_disconnect(msg->ptr);
		break;
	case BT_TWS_CONNECTION_EVENT:
		bt_manager_audio_le_resume_scan();
		break;
	case BT_TWS_DISCONNECTION_EVENT:
		bt_manager_audio_le_pause_scan();
		lemusic_disconnect_conn();
		break;
	case BT_AUDIO_DISCONNECTED:
		lemusic_handle_audio_disconnect(msg->ptr);
		break;
	case BT_AUDIO_DISCOVER_ENDPOINTS:
		lemusic_discover_endpoints(msg->ptr);
		break;
	case BT_AUDIO_STREAM_CONFIG_CODEC:
		lemusic_handle_config_codec(msg->ptr);
		break;
	case BT_AUDIO_STREAM_PREFER_QOS:
		lemusic_handle_prefer_qos(msg->ptr);
		break;
	case BT_AUDIO_STREAM_CONFIG_QOS:
		lemusic_handle_config_qos(msg->ptr);
		break;
	case BT_AUDIO_STREAM_ENABLE:
		lemusic_handle_enable(msg->ptr);
		break;
	case BT_AUDIO_STREAM_UPDATE:
		lemusic_handle_update(msg->ptr);
		break;
	case BT_AUDIO_STREAM_DISABLE:
		lemusic_handle_disable(msg->ptr);
		break;
	case BT_AUDIO_STREAM_START:
		lemusic_handle_start(msg->ptr);
		break;
	case BT_AUDIO_STREAM_STOP:
		lemusic_handle_stop(msg->ptr);
		break;
	case BT_AUDIO_STREAM_RELEASE:
		lemusic_handle_release(msg->ptr);
		break;
	case BT_AUDIO_STREAM_RESTORE:
		lemusic_handle_restore(msg->ptr);
		break;
	case BT_AUDIO_SWITCH:
		leaudio_handle_switch();
		break;

	/* volume controller */
	case BT_VOLUME_CLIENT_UP:
	case BT_VOLUME_CLIENT_UNMUTE_UP:
		lemusic_handle_client_volume(true, false);
		break;
	case BT_VOLUME_CLIENT_DOWN:
	case BT_VOLUME_CLIENT_UNMUTE_DOWN:
		lemusic_handle_client_volume(false, false);
		break;

	/* volume renderer */
	case BT_VOLUME_VALUE:
		lemusic_handle_volume_value(msg->ptr);
		break;
	case BT_VOLUME_MUTE:
		lemusic_handle_volume_mute(msg->ptr);
		break;
	case BT_VOLUME_UNMUTE:
		lemusic_handle_volume_unmute(msg->ptr);
		break;

	/* mic */
	case BT_MIC_MUTE:
		lemusic_handle_mic_mute(msg->ptr);
		break;
	case BT_MIC_UNMUTE:
		lemusic_handle_mic_unmute(msg->ptr);
		break;

	/* media device */
	case BT_MEDIA_SERVER_PLAY:
		SYS_LOG_INF("server play\n");
		bt_manager_media_play();
		break;
	case BT_MEDIA_SERVER_PAUSE:
		SYS_LOG_INF("server pause\n");
		bt_manager_media_pause();
		break;
	case BT_MEDIA_SERVER_NEXT_TRACK:
		SYS_LOG_INF("server next\n");
		bt_manager_media_play_next();
		break;
	case BT_MEDIA_SERVER_PREV_TRACK:
		SYS_LOG_INF("server prev\n");
		bt_manager_media_play_previous();
		break;

	/* media controller */
	case BT_MEDIA_PLAY:
		SYS_LOG_INF("play\n");
		bt_manager_media_server_play();
		break;
	case BT_MEDIA_PAUSE:
		SYS_LOG_INF("pause\n");
		bt_manager_media_server_pause();
		break;
	case BT_MEDIA_STOP:
		SYS_LOG_INF("stop\n");
		bt_manager_media_server_stop();
		break;

	/* call */

	default:
		break;
	}
}

void lemusic_input_event_proc(struct app_msg *msg)
{
	switch (msg->cmd) {
	case MSG_BT_PLAY_PAUSE_RESUME:
		if (bt_manager_media_get_status() == BT_STATUS_PLAYING) {
			SYS_LOG_INF("pause\n");
			bt_manager_media_pause();
		} else {
			SYS_LOG_INF("play\n");
			bt_manager_media_play();
		}
		break;

	case MSG_BT_PLAY_NEXT:
		SYS_LOG_INF("next\n");
		bt_manager_media_play_next();
		break;

	case MSG_BT_PLAY_PREVIOUS:
		SYS_LOG_INF("prev\n");
		bt_manager_media_play_previous();
		break;

	case MSG_BT_PLAY_VOLUP:
		lemusic_handle_client_volume(true, true);
		break;

	case MSG_BT_PLAY_VOLDOWN:
		lemusic_handle_client_volume(false, true);
		break;

	default:
		break;
	}
}

void lemusic_tts_event_proc(struct app_msg *msg)
{
	struct lemusic_app_t *lemusic = lemusic_get_app();

	switch (msg->value) {
	case TTS_EVENT_START_PLAY:
		lemusic->tts_playing = 1;
		if (thread_timer_is_running(&lemusic->monitor_timer)) {
			thread_timer_stop(&lemusic->monitor_timer);
		}
		lemusic_stop_playback();
		lemusic_exit_playback();
		lemusic_stop_capture();
		lemusic_exit_capture();
		break;
	case TTS_EVENT_STOP_PLAY:
		lemusic->tts_playing = 0;
		if (thread_timer_is_running(&lemusic->monitor_timer)) {
			thread_timer_stop(&lemusic->monitor_timer);
		}
		thread_timer_init(&lemusic->monitor_timer, lemusic_tts_restore,
				  NULL);
		thread_timer_start(&lemusic->monitor_timer, 1000, 0);
		break;
	}
}
