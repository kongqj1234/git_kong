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

static io_stream_t lemusic_create_playback_stream(struct bt_audio_chan_info *info)
{
	int ret = 0;
	io_stream_t input_stream = NULL;
	int size;

	size = info->sdu;
	if (size & 0x01) {
		size++;
		SYS_LOG_INF("sdu resize: %d %d\n", info->sdu, size);
	}

	int buff_size = media_mem_get_cache_pool_size_ext(INPUT_PLAYBACK, AUDIO_STREAM_LE_AUDIO,
		bt_manager_audio_codec_type(info->format), size, 24);
	if (buff_size <= 0) {
		goto exit;
	}
	input_stream = ringbuff_stream_create_ext(
			media_mem_get_cache_pool(INPUT_PLAYBACK, AUDIO_STREAM_LE_AUDIO),
			buff_size);

	if (!input_stream) {
		goto exit;
	}

	ret = stream_open(input_stream, MODE_IN_OUT | MODE_READ_BLOCK | MODE_BLOCK_TIMEOUT);
	if (ret) {
		stream_destroy(input_stream);
		input_stream = NULL;
	}

exit:
	SYS_LOG_INF("%p\n", input_stream);
	return input_stream;
}

static io_stream_t lemusic_create_source_stream(struct bt_audio_chan_info *info)
{
	io_stream_t stream = NULL;
	int ret;

	int buff_size = media_mem_get_cache_pool_size_ext(OUTPUT_CAPTURE, AUDIO_STREAM_LE_AUDIO,
		bt_manager_audio_codec_type(info->format), info->sdu, 2);
	if (buff_size <= 0) {
		goto exit;
	}
	stream = ringbuff_stream_create_ext(
			media_mem_get_cache_pool(OUTPUT_CAPTURE, AUDIO_STREAM_LE_AUDIO),
			buff_size);
	if (!stream) {
		goto exit;
	}

	ret = stream_open(stream, MODE_OUT);
	if (ret) {
		stream_destroy(stream);
		stream = NULL;
		goto exit;
	}

exit:
	SYS_LOG_INF("%p\n", stream);
	return stream;
}

int lemusic_init_capture(void)
{
	struct lemusic_slave_device *slave = &lemusic_get_app()->slave;
	struct bt_audio_chan *chan = &slave->source_chan;
	struct bt_audio_chan_info chan_info;
	io_stream_t source_stream = NULL;
	media_init_param_t init_param;
	int ret;

	if (slave->capture_player) {
		SYS_LOG_INF("already\n");
		return -EALREADY;
	}

	ret = bt_manager_audio_stream_info(chan, &chan_info);
	if (ret) {
		return ret;
	}

	/* wait until start_capture */
#ifdef CONFIG_PLAYTTS
	tts_manager_wait_finished(false);
#endif

	source_stream = lemusic_create_source_stream(&chan_info);
	if (!source_stream) {
		goto err_exit;
	}

	memset(&init_param, 0, sizeof(media_init_param_t));

	init_param.type = MEDIA_SRV_TYPE_CAPTURE;
	init_param.stream_type = AUDIO_STREAM_LE_AUDIO;
	init_param.efx_stream_type = AUDIO_STREAM_LE_AUDIO;

	init_param.capture_format = bt_manager_audio_codec_type(chan_info.format);
	init_param.capture_sample_rate_input = chan_info.sample;
	init_param.capture_sample_rate_output = chan_info.sample;
	init_param.capture_sample_bits = 16;
	// TODO:
#ifdef CONFIG_AUDIO_VOICE_HARDWARE_REFERENCE
	init_param.capture_channels_input = chan_info.channels + 1;
#else
	init_param.capture_channels_input = chan_info.channels;
#endif
	init_param.capture_channels_output = chan_info.channels;
	init_param.capture_bit_rate = chan_info.kbps;
	init_param.capture_input_stream = NULL;
	init_param.capture_output_stream = source_stream;
	init_param.waitto_start = 1;
	init_param.device_info.tx_chan.validate = 1;
	init_param.device_info.tx_chan.type = MEDIA_AUDIO_DEVICE_TYPE_CIS;
	init_param.device_info.tx_chan.bt_chan.handle = chan->handle;
	init_param.device_info.tx_chan.bt_chan.id = chan->id;
	init_param.device_info.tx_chan.timeline_owner = chan_info.chan;

	SYS_LOG_INF("format: %d, sample_rate: %d, channels: %d, kbps: %d\n",
		chan_info.format, chan_info.sample, chan_info.channels,
		chan_info.kbps);

	slave->capture_player = media_player_open(&init_param);
	if (!slave->capture_player) {
		goto err_exit;
	}

	slave->source_stream = source_stream;

	SYS_LOG_INF("%p\n", slave->capture_player);

	return 0;

err_exit:
	if (source_stream) {
		stream_close(source_stream);
		stream_destroy(source_stream);
	}

	SYS_LOG_ERR("open failed\n");
	return -EINVAL;
}

int lemusic_start_capture(void)
{
	struct lemusic_slave_device *slave = &lemusic_get_app()->slave;

	if (!slave->capture_player) {
		SYS_LOG_INF("not ready\n");
		return -EINVAL;
	}

	if (slave->capture_player_run) {
		SYS_LOG_INF("already\n");
		return -EINVAL;
	}

#ifdef CONFIG_PLAYTTS
	tts_manager_lock();
	tts_manager_wait_finished(false);
#endif

	media_player_play(slave->capture_player);
	/*
	 * NOTE: sleep for resample page miss, capture/playback are
	 * shared, so only need to sleep once.
	 */
	if (!slave->playback_player_load) {
		os_sleep(OS_MSEC(10));
	}
	slave->capture_player_load = 1;

	bt_manager_audio_source_stream_set_single(&slave->source_chan,
					slave->source_stream, 0);

	slave->capture_player_run = 1;

	SYS_LOG_INF("%p\n", slave->capture_player);

	return 0;
}

int lemusic_stop_capture(void)
{
	struct lemusic_slave_device *slave = &lemusic_get_app()->slave;

	if (!slave->capture_player || !slave->capture_player_run) {
		SYS_LOG_INF("not ready\n");
		return -EINVAL;
	}

	bt_manager_audio_source_stream_set_single(&slave->source_chan,
					NULL, 0);

	if (slave->capture_player_load) {
		media_player_stop(slave->capture_player);
	}

#ifdef CONFIG_PLAYTTS
	tts_manager_unlock();
#endif

	if (slave->source_stream) {
		stream_close(slave->source_stream);
	}

	slave->adc_to_bt_started = 0;
	slave->capture_player_run = 0;

	SYS_LOG_INF("%p\n", slave->capture_player);

	return 0;
}

int lemusic_exit_capture(void)
{
	struct lemusic_slave_device *slave = &lemusic_get_app()->slave;

	if (!slave->capture_player) {
		SYS_LOG_INF("already\n");
		return -EALREADY;
	}

	media_player_close(slave->capture_player);

	if (slave->source_stream) {
		stream_destroy(slave->source_stream);
		slave->source_stream = NULL;
	}

	SYS_LOG_INF("%p\n", slave->capture_player);

	slave->capture_player = NULL;
	slave->capture_player_load = 0;
	slave->capture_player_run = 0;

	return 0;
}


/* find the first active sink chan */
static void set_sink_chan_stream(io_stream_t stream)
{
	struct lemusic_slave_device *slave = &lemusic_get_app()->slave;
	struct bt_audio_chan *chan;
	int i;

	for (i = 0; i < NUM_OF_SINK_CHAN; i++) {
		chan = &slave->sink_chans[i];
		if (chan->handle == 0) {
			continue;
		}

		// TODO: need to check if active or not?!
		bt_manager_audio_sink_stream_set(chan, stream);
		// TODO: bind all sink_chan
	}
}

int lemusic_init_playback(void)
{
	struct lemusic_slave_device *slave = &lemusic_get_app()->slave;
	struct bt_audio_chan *chan;
	struct bt_audio_chan_info chan_info;
	io_stream_t input_stream = NULL;
	media_init_param_t init_param;
	int ret;

	if (slave->playback_player) {
		// TODO: check current playback_player's cis stream_count???
#if 1	/* stop and exit current playback */
		lemusic_stop_playback();
		lemusic_exit_playback();
		SYS_LOG_INF("reinit %d\n", slave->num_of_sink_chan);
#else
		SYS_LOG_INF("already\n");
		return -EALREADY;
#endif
	}

	chan = slave->active_sink_chan;
	if (!chan) {
		SYS_LOG_INF("no chan\n");
		return -EINVAL;
	}

	ret = bt_manager_audio_stream_info(chan, &chan_info);
	if (ret) {
		return ret;
	}

#ifdef CONFIG_PLAYTTS
	tts_manager_wait_finished(false);
#endif

	memset(&init_param, 0, sizeof(media_init_param_t));
	init_param.type = MEDIA_SRV_TYPE_PLAYBACK;

	init_param.format = bt_manager_audio_codec_type(chan_info.format);
	input_stream = lemusic_create_playback_stream(&chan_info);
	init_param.stream_type = AUDIO_STREAM_LE_AUDIO;
	init_param.efx_stream_type = AUDIO_STREAM_LE_AUDIO;
	init_param.sample_rate = chan_info.sample;
	init_param.sample_bits = 32;
	init_param.input_stream = input_stream;
	init_param.output_stream = NULL;
	init_param.event_notify_handle = NULL;
	init_param.support_tws = 1;
	init_param.dumpable = 1;
	if (slave->num_of_sink_chan == 2) {
		init_param.channels = 2;	/* force 2 channles */
		init_param.nav_channel_separate = 1;
	} else {
		init_param.channels = chan_info.channels;
	}
	init_param.waitto_start = 1;
	init_param.bit_rate = chan_info.kbps;
	init_param.device_info.rx_chan.validate = 1;
	init_param.device_info.rx_chan.type = MEDIA_AUDIO_DEVICE_TYPE_CIS;
	init_param.device_info.rx_chan.bt_chan.handle = chan->handle;
	init_param.device_info.rx_chan.bt_chan.id = chan->id;
	init_param.device_info.rx_chan.timeline_owner = chan_info.chan;

	// audio_system_set_output_sample_rate(48);

	SYS_EVENT_INF(EVENT_LEMUSIC_PLAYER_OPEN,slave->num_of_sink_chan,chan_info.kbps);

	SYS_LOG_INF("format: %d, sample_rate: %d, channels: %d bitrate:%d %p\n",
		chan_info.format, chan_info.sample, chan_info.channels, chan_info.kbps,chan_info.chan);

	slave->sink_stream = input_stream;

	slave->playback_player = media_player_open(&init_param);
	if (!slave->playback_player) {
		goto err_exit;
	}

	media_player_fade_in(slave->playback_player, 80);

	SYS_LOG_INF("num_of_sink_chan: %d, %p\n", slave->num_of_sink_chan,
		slave->playback_player);

	return 0;

err_exit:
	if (input_stream) {
		stream_close(input_stream);
		stream_destroy(input_stream);
	}

	SYS_LOG_ERR("open failed\n");
	return -EINVAL;
}

int lemusic_start_playback(void)
{
	struct lemusic_slave_device *slave = &lemusic_get_app()->slave;

	if (!slave->playback_player) {
		SYS_LOG_INF("not ready\n");
		return -EINVAL;
	}

	if (slave->playback_player_run) {
		SYS_LOG_INF("already\n");
		return -EINVAL;
	}

	media_player_play(slave->playback_player);
	/*
	 * NOTE: sleep for resample page miss, capture/playback are
	 * shared, so only need to sleep once.
	 */
	if (!slave->capture_player_load) {
		os_sleep(OS_MSEC(10));
	}
	slave->playback_player_load = 1;

	set_sink_chan_stream(slave->sink_stream);

	slave->playback_player_run = 1;

	SYS_LOG_INF("%p\n", slave->playback_player);

	return 0;
}

int lemusic_stop_playback(void)
{
	struct lemusic_slave_device *slave = &lemusic_get_app()->slave;

	if (!slave->playback_player || !slave->playback_player_run) {
		SYS_LOG_INF("not ready\n");
		return -EINVAL;
	}

	set_sink_chan_stream(NULL);

	media_player_fade_out(slave->playback_player, 10);

	/* reserve time to fade out */
	os_sleep(60);


	if (slave->playback_player_load) {
		media_player_stop(slave->playback_player);
	}

	if (slave->sink_stream) {
		stream_close(slave->sink_stream);
	}

	slave->bt_to_dac_started = 0;
	slave->playback_player_run = 0;

	SYS_LOG_INF("%p\n", slave->playback_player);

	return 0;
}

int lemusic_exit_playback(void)
{
	struct lemusic_slave_device *slave = &lemusic_get_app()->slave;

	if (!slave->playback_player) {
		SYS_LOG_INF("already\n");
		return -EALREADY;
	}

	media_player_close(slave->playback_player);

	if (slave->sink_stream) {
		stream_destroy(slave->sink_stream);
		slave->sink_stream = NULL;
	}

	SYS_LOG_INF("%p\n", slave->playback_player);

	slave->playback_player = NULL;
	slave->playback_player_load = 0;
	slave->playback_player_run = 0;

	return 0;
}
