/*
 * Copyright (c) 2023 Actions Semiconductor Co., Ltd
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#include "lemusic.h"

static struct lemusic_app_t *p_lemusic = NULL;

static int _lemusic_init(void *p1, void *p2, void *p3)
{
	if (p_lemusic) {
		return 0;
	}

	p_lemusic = app_mem_malloc(sizeof(struct lemusic_app_t));
	if (!p_lemusic) {
		SYS_LOG_ERR("malloc failed!\n");
		return -ENOMEM;
	}

#if 0
	bt_manager_set_user_visual(1,0,0,BTSRV_SCAN_MODE_DEFAULT_INQUIRY_PAGE);
	btif_br_auto_reconnect_stop(BTSRV_STOP_AUTO_RECONNECT_ALL);
	btif_br_disconnect_device(BTSRV_DISCONNECT_PHONE_MODE);
#endif

	lemusic_view_init();

	memset(p_lemusic, 0, sizeof(struct lemusic_app_t));

	if(tts_manager_is_playing()){
		p_lemusic->tts_playing = 1;
	}

	bt_manager_audio_stream_restore(BT_TYPE_LE);
	//bt_manager_audio_le_resume_scan();
	//bt_manager_tws_sync_enable_lea_dir_adv(true);
	//bt_manager_tws_set_leaudio_active(1);

#ifdef CONFIG_SOC_DVFS_DYNAMIC_LEVEL
	soc_dvfs_set_level(SOC_DVFS_LEVEL_FULL_PERFORMANCE, "lemusic");
#endif
	SYS_LOG_INF("init ok\n");
	return 0;
}

static int  _lemusic_exit(void)
{
	if (!p_lemusic) {
		goto exit;
	}

	if (thread_timer_is_running(&p_lemusic->monitor_timer)) {
		thread_timer_stop(&p_lemusic->monitor_timer);
	}

	//bt_manager_audio_le_pause_scan();
	//bt_manager_tws_sync_enable_lea_dir_adv(false);
	//bt_manager_tws_set_leaudio_active(0);

	lemusic_stop_playback();
	lemusic_exit_playback();

	lemusic_stop_capture();
	lemusic_exit_capture();

	lemusic_view_deinit();

	app_mem_free(p_lemusic);

	p_lemusic = NULL;

#ifdef CONFIG_PROPERTY
	property_flush_req(NULL);
#endif

#ifdef CONFIG_SOC_DVFS_DYNAMIC_LEVEL
	soc_dvfs_unset_level(SOC_DVFS_LEVEL_FULL_PERFORMANCE, "lemusic");
#endif

exit:
	SYS_LOG_INF("exit ok\n");

	return 0;
}

struct lemusic_app_t *lemusic_get_app(void)
{
	return p_lemusic;
}

static int _lemusic_proc_msg(struct app_msg *msg)
{
	SYS_LOG_INF("type %d, value %d\n", msg->type, msg->value);
	switch (msg->type) {
	case MSG_BT_EVENT:
		lemusic_bt_event_proc(msg);
		break;
	case MSG_INPUT_EVENT:
		lemusic_input_event_proc(msg);
		break;
	case MSG_TTS_EVENT:
		lemusic_tts_event_proc(msg);
		break;
	case MSG_EXIT_APP:
		_lemusic_exit();
		break;
	default:
		break;
	}
	return 0;
}

static int _lemusic_dump_app_state(void)
{
	print_buffer_lazy(APP_ID_LEMUSIC, (void *)lemusic_get_app(),
					  sizeof(struct lemusic_app_t));
	return 0;
}

DESKTOP_PLUGIN_DEFINE(DESKTOP_PLUGIN_ID_LE_MUSIC, _lemusic_init, _lemusic_exit, _lemusic_proc_msg, \
	_lemusic_dump_app_state, NULL, NULL, NULL);
