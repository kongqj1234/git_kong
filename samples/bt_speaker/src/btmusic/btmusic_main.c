/*
 * Copyright (c) 2023 Actions Semiconductor Co., Ltd
 *
 * SPDX-License-Identifier: Apache-2.0
 */

/**
 * @file
 * @brief bt music app main.
 */

#include "btmusic.h"
#include "tts_manager.h"
#ifdef CONFIG_PROPERTY
#include "property_manager.h"
#endif

#ifdef CONFIG_ACT_EVENT
#include <app_act_event_id.h>
#include <logging/log_core.h>
LOG_MODULE_DECLARE(main, CONFIG_ACT_EVENT_APP_COMPILE_LEVEL);
#endif

static struct btmusic_app_t *p_btmusic_app;

#define DEFAULT_CONTEXTS	(BT_AUDIO_CONTEXT_UNSPECIFIED | \
				BT_AUDIO_CONTEXT_MEDIA)

static struct bt_broadcast_qos source_qos = {
	.packing = BT_AUDIO_PACKING_INTERLEAVED,
	.framing = BT_AUDIO_UNFRAMED,
	.phy = BT_AUDIO_PHY_2M,
	.rtn = 2,
	.max_sdu = BROADCAST_SDU,
	/* max_transport_latency, unit: ms */
	.latency = BROADCAST_LAT,
	/* sdu_interval, unit: us */
	.interval = BROADCAST_SDU_INTERVAL,
	/* presentation_delay, unit: us */
	.delay = BCST_QOS_DELAY,
	/* processing_time, unit: us */
	.processing = 9000,
};

#ifdef CONFIG_BT_MUSIC_FREQPOINT_ENERGY_DEMO
static void btmusic_display_freqpoint_energy(struct thread_timer *ttimer,
					     void *expiry_fn_arg)
{
	short temp_info[12] = {0};
	if (btmusic_a2dp_get_freqpoint_energy(temp_info, sizeof(temp_info)) == 0) {
		SYS_LOG_INF("fp energy:%x,%x,%x,%x,%x,%x,%x,%x,%x\n",
			    temp_info[0],
			    temp_info[1],
			    temp_info[2],
			    temp_info[3],
			    temp_info[4],
			    temp_info[5],
			    temp_info[6],
			    temp_info[7], temp_info[8]);
	}
}
#endif

void btmusic_delay_start(struct thread_timer *ttimer, void *expiry_fn_arg)
{
	if (!p_btmusic_app || p_btmusic_app->playback_player)
		return;

	SYS_LOG_INF("in");
	bt_manager_audio_stream_restore(BT_TYPE_BR);
}

int btmusic_bms_source_init(void)
{
	struct bt_broadcast_source_create_param param = { 0 };
	struct bt_broadcast_source_big_param big_param;
	struct bt_le_per_adv_param per_adv_param = { 0 };
	struct bt_le_adv_param adv_param = { 0 };

#if (BROADCAST_NUM_BIS != 2)
	struct bt_broadcast_subgroup_1 subgroup = { 0 };
#else
	struct bt_broadcast_subgroup_2 subgroup = { 0 };
#endif
	// TODO:
	uint16_t appearance = 0x885;	/* Audio Source + Broadcasting Device */
	int ret;

	if (!p_btmusic_app)
		return -EINVAL;

	SYS_LOG_INF("%d", p_btmusic_app->bms_source);

	p_btmusic_app->bms_source = 1;

	if (thread_timer_is_running(&p_btmusic_app->broadcast_start_timer))
		thread_timer_stop(&p_btmusic_app->broadcast_start_timer);

#if (BROADCAST_NUM_BIS == 2)
	subgroup.num_bis = 2;
#else
	subgroup.num_bis = 1;
#endif
	subgroup.format = BT_AUDIO_CODEC_LC3;
	subgroup.frame_duration = BROADCAST_DURATION;
	subgroup.blocks = 1;
	subgroup.sample_rate = 48;
	subgroup.octets = BROADCAST_OCTETS;
#if (BROADCAST_NUM_BIS != 2)
#if (BROADCAST_CH == 2)
	subgroup.locations = BT_AUDIO_LOCATIONS_FL | BT_AUDIO_LOCATIONS_FR;
#else
	subgroup.locations = BT_AUDIO_LOCATIONS_FL;
#endif
#endif
	subgroup.language = BT_LANGUAGE_UNKNOWN;
	subgroup.contexts = DEFAULT_CONTEXTS;

#if (BROADCAST_NUM_BIS == 2)
	subgroup.bis[0].locations = BT_AUDIO_LOCATIONS_FL;
	subgroup.bis[1].locations = BT_AUDIO_LOCATIONS_FR;
#endif

	big_param.iso_interval = BROADCAST_ISO_INTERVAL;
	big_param.max_pdu = BROADCAST_PDU;
	big_param.nse = BROADCAST_NSE;
	big_param.bn = BROADCAST_BN;
	big_param.irc = BROADCAST_IRC;
	big_param.pto = BROADCAST_PTO;

	/* BT_LE_EXT_ADV_NCONN */
	adv_param.id = BT_ID_DEFAULT;
	/* [150ms, 150ms] by default */
	adv_param.interval_min = 128/*BT_GAP_ADV_FAST_INT_MAX_2*/;
	adv_param.interval_max = 128/*BT_GAP_ADV_FAST_INT_MAX_2*/;
	adv_param.options = BT_LE_ADV_OPT_EXT_ADV;
	adv_param.options |= BT_LE_ADV_OPT_USE_IDENTITY;
	adv_param.sid = BT_EXT_ADV_SID_BROADCAST;

	/* 100ms */
	per_adv_param.interval_min = PA_INTERVAL;
	per_adv_param.interval_max = PA_INTERVAL;

#if ENABLE_ENCRYPTION
	param.encryption = true;
	param.broadcast_code[0] = 0x55;
	param.broadcast_code[1] = 0xaa;
	memcpy(p_btmusic_app->broadcast_code, param.broadcast_code, 16);
#endif

	param.broadcast_id = broadcast_get_broadcast_id();
	if (param.broadcast_id == INVALID_BROADCAST_ID) {
		p_btmusic_app->bms_source = 0;
		SYS_LOG_ERR("get broadcast failed\n");
		return -EINVAL;
	}

	param.local_name = broadcast_get_local_name();
	param.broadcast_name = broadcast_get_broadcast_name();
	param.qos = p_btmusic_app->qos;
	param.appearance = appearance;
	param.num_subgroups = 1;
	param.subgroup = (struct bt_broadcast_subgroup *)&subgroup;
	param.big_param = &big_param;
	param.per_adv_param = &per_adv_param;
	param.adv_param = &adv_param;

	ret = bt_manager_broadcast_source_create(&param);
	if (ret < 0) {
		SYS_LOG_ERR("failed");
		p_btmusic_app->bms_source = 0;
		thread_timer_start(&p_btmusic_app->broadcast_start_timer, 300, 0);
		return ret;
	}

	p_btmusic_app->broadcast_retransmit_number = BROADCAST_TRANSMIT_NUMBER;
	p_btmusic_app->broadcast_id = param.broadcast_id;

	if (app_tws_status_get_enable()) {
		bt_manager_set_user_visual(true,false,false,0);
	}

	//btmusic_pawr_adv_start();

	return 0;
}

int btmusic_bms_source_exit(void)
{
	if (thread_timer_is_running(&p_btmusic_app->broadcast_start_timer))
		thread_timer_stop(&p_btmusic_app->broadcast_start_timer);
	bt_manager_broadcast_source_disable(p_btmusic_app->broadcast_id);
	bt_manager_broadcast_source_release(p_btmusic_app->broadcast_id);

#if 1
    //bt_manager_pawr_adv_stop();
#endif
	bt_manager_a2dp_halt_ldac(false); // resume ldac

	p_btmusic_app->bms_source = 0;
	return 0;
}

int btmusic_get_auracast_mode(void)
{
	return system_app_get_auracast_mode();
}

void btmusic_set_auracast_mode(int mode)
{
	if (!p_btmusic_app)
		return;

	if(mode == btmusic_get_auracast_mode())
		return;

#ifdef CONFIG_BT_MUSIC_AUTO_SWITCH_BMR
	if (thread_timer_is_running(&p_btmusic_app->broadcast_switch_timer))
		thread_timer_stop(&p_btmusic_app->broadcast_switch_timer);
#endif

	SYS_EVENT_INF(EVENT_BTMUSIC_AURACAST_MODE, mode);
	if(!mode){
		if (1 == p_btmusic_app->bms_source) {
			btmusic_bms_source_exit();
		}

		//bt_manager_pawr_adv_stop();
		system_app_set_auracast_mode(0);
#ifdef CONFIG_SOC_DVFS_DYNAMIC_LEVEL
		if (p_btmusic_app->bms_dvfs) {
			soc_dvfs_unset_level(p_btmusic_app->bms_dvfs, "bms_br");
			p_btmusic_app->bms_dvfs = 0;
		}
#endif
	}else{
#ifdef CONFIG_SOC_DVFS_DYNAMIC_LEVEL
		if (0 == p_btmusic_app->bms_dvfs) {
			p_btmusic_app->bms_dvfs = BCST_FREQ;
			soc_dvfs_set_level(p_btmusic_app->bms_dvfs , "bms_br");
		}
#endif

		btmusic_bms_source_init();
		system_app_set_auracast_mode(1);
	}
}

#ifdef CONFIG_BT_MUSIC_AUTO_SWITCH_BMR
static void btmusic_auracast_switch_handler(struct thread_timer *ttimer,
				   void *expiry_fn_arg){
	if (NULL == p_btmusic_app) {
		return;
	}
	if(!p_btmusic_app->playing && btmusic_get_auracast_mode()){
		SYS_LOG_INF("switch to bmr\n");
		system_app_set_auracast_mode(2);
		system_app_launch_add(DESKTOP_PLUGIN_ID_BMR);
	}
}
#endif

void btmusic_player_reset_trigger(void)
{
	struct app_msg msg = { 0 };

	if (NULL == p_btmusic_app) {
		return;
	}

	if (!p_btmusic_app->restart) {
		SYS_LOG_INF("restart\n");
		msg.type = MSG_BTMUSIC_APP_EVENT;
		msg.cmd = MSG_BTMUSIC_MESSAGE_CMD_PLAYER_RESET;
		send_async_msg(CONFIG_FRONT_APP_NAME, &msg);
		p_btmusic_app->restart = 1;
	}
}

static void btmusic_bms_start_handler(struct thread_timer *ttimer,
				   void *expiry_fn_arg){
	if (NULL == p_btmusic_app) {
		return;
	}

	SYS_LOG_INF("%d", system_app_get_auracast_mode());

	if(1 == btmusic_get_auracast_mode()){
		btmusic_bms_source_init();
	}
}

static int _btmusic_init(void *p1, void *p2, void *p3)
{
	int ret = 0;

	if (p_btmusic_app) {
		return 0;
	}

	SYS_LOG_INF("in");

	p_btmusic_app = app_mem_malloc(sizeof(struct btmusic_app_t));
	if (!p_btmusic_app) {
		SYS_LOG_ERR("malloc fail!\n");
		return -ENOMEM;
	}

	memset(p_btmusic_app, 0, sizeof(struct btmusic_app_t));
	p_btmusic_app->qos = &source_qos;

	btmusic_view_init();

	if(tts_manager_is_playing()){
		p_btmusic_app->tts_playing = 1;
	}

	//todo
	bt_manager_stream_enable(STREAM_TYPE_A2DP, true);

	bt_manager_set_stream_type(AUDIO_STREAM_MUSIC);

#ifdef CONFIG_BT_MUSIC_FREQPOINT_ENERGY_DEMO
	thread_timer_init(&p_btmusic_app->energy_timer,
			  btmusic_display_freqpoint_energy, NULL);
	thread_timer_start(&p_btmusic_app->energy_timer, 100, 100);
#endif

	thread_timer_init(&p_btmusic_app->resume_timer, btmusic_delay_resume, NULL);
	thread_timer_init(&p_btmusic_app->play_timer, btmusic_delay_start, NULL);
	thread_timer_init(&p_btmusic_app->broadcast_start_timer, btmusic_bms_start_handler,
			  NULL);
#ifdef CONFIG_BT_MUSIC_AUTO_SWITCH_BMR
	thread_timer_init(&p_btmusic_app->broadcast_switch_timer, btmusic_auracast_switch_handler,
			  NULL);
#endif

#ifdef CONFIG_APP_TWS
	{
		if (app_tws_status_get_enable()) {
	#ifdef CONFIG_APP_TWS_SNOOP
			if(app_tws_status_get_role() == APP_TWS_ROLE_PRIMARY) {
				app_tws_on_source_switch(true);
			}
	#endif
		} else {
			if(app_tws_status_get_mode() == APP_TWS_MODE_BIS) {
				if (bt_manager_is_tws_paired_valid() && bt_manager_is_auto_reconnect_runing()) {
					SYS_LOG_INF("snoop connecting.");
				} else {
					app_tws_bis_mode_auto_connect(app_tws_status_get_role());
				}
			}
		}
	}
#endif

	if (btmusic_get_auracast_mode()){
		system_app_set_auracast_mode(1);
#ifdef CONFIG_SOC_DVFS_DYNAMIC_LEVEL
		if (0 == p_btmusic_app->bms_dvfs) {
			p_btmusic_app->bms_dvfs = BCST_FREQ;
			soc_dvfs_set_level(p_btmusic_app->bms_dvfs, "bms_br");
		}
#endif
		btmusic_bms_source_init();
	} else {
		thread_timer_start(&p_btmusic_app->play_timer, 800, 0);
	}

#ifdef CONFIG_TWS
#ifndef CONFIG_TWS_BACKGROUND_BT
	bt_manager_resume_phone();
#endif
#endif

	SYS_LOG_INF("out");
	return ret;
}

static int _btmusic_exit(void)
{
	if (!p_btmusic_app)
		goto exit;

#ifdef CONFIG_BT_MUSIC_FREQPOINT_ENERGY_DEMO
	if (thread_timer_is_running(&p_btmusic_app->energy_timer))
		thread_timer_stop(&p_btmusic_app->energy_timer);
#endif

	if (thread_timer_is_running(&p_btmusic_app->resume_timer))
		thread_timer_stop(&p_btmusic_app->resume_timer);

	if (thread_timer_is_running(&p_btmusic_app->play_timer))
		thread_timer_stop(&p_btmusic_app->play_timer);

	if (thread_timer_is_running(&p_btmusic_app->broadcast_start_timer))
		thread_timer_stop(&p_btmusic_app->broadcast_start_timer);

#ifdef CONFIG_BT_MUSIC_AUTO_SWITCH_BMR
	if (thread_timer_is_running(&p_btmusic_app->broadcast_switch_timer))
		thread_timer_stop(&p_btmusic_app->broadcast_switch_timer);
#endif

#if ENABLE_PADV_APP
	padv_tx_deinit();
#endif

	bt_manager_stream_enable(STREAM_TYPE_A2DP, false);

	btmusic_stop_playback();

	btmusic_exit_playback();

	btmusic_bms_stop_capture();
	btmusic_bms_exit_capture();

	btmusic_bms_source_exit();

	btmusic_view_deinit();

#ifdef CONFIG_SOC_DVFS_DYNAMIC_LEVEL
	if(p_btmusic_app->set_dvfs_level){
		soc_dvfs_unset_level(p_btmusic_app->set_dvfs_level, "btmusic");
		p_btmusic_app->set_dvfs_level = 0;
	}
	if(p_btmusic_app->bms_dvfs){
		soc_dvfs_unset_level(p_btmusic_app->bms_dvfs, "bms_br");
		p_btmusic_app->bms_dvfs = 0;
	}
#endif

	app_mem_free(p_btmusic_app);
	p_btmusic_app = NULL;

#ifdef CONFIG_PROPERTY
	property_flush_req(NULL);
#endif

 exit:
	SYS_LOG_INF("exit finished\n");

	return 0;
}

static int btmusic_proc_msg(struct app_msg *msg)
{
	SYS_LOG_INF("type %d, cmd %d, value %d\n", msg->type,
		    msg->cmd, msg->value);
	switch (msg->type) {
	case MSG_EXIT_APP:
		_btmusic_exit();
		break;
	case MSG_BT_EVENT:
		btmusic_bt_event_proc(msg);
		break;
	case MSG_INPUT_EVENT:
		btmusic_input_event_proc(msg);
		break;
	case MSG_TTS_EVENT:
		btmusic_tts_event_proc(msg);
		break;
	case MSG_BTMUSIC_APP_EVENT:
		btmusic_app_event_proc(msg);
		break;
	default:
		SYS_LOG_ERR("error: 0x%x!\n", msg->type);
		break;
	}
	return 0;
}

struct btmusic_app_t *btmusic_get_app(void)
{
	return p_btmusic_app;
}

static int btmusic_dump_app_state(void)
{
	print_buffer_lazy(APP_ID_BTMUSIC, (void *)btmusic_get_app(),
					  sizeof(struct btmusic_app_t));
	return 0;
}

DESKTOP_PLUGIN_DEFINE(DESKTOP_PLUGIN_ID_BR_MUSIC, _btmusic_init, _btmusic_exit, btmusic_proc_msg, \
	btmusic_dump_app_state, NULL, NULL, NULL);
