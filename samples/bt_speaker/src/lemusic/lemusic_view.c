/*
 * Copyright (c) 2023 Actions Semiconductor Co., Ltd
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#include "lemusic.h"

#define BT_STATUS_LEMUSIC_ALL 1	/* non-zero */

static const ui_key_map_t lemusic_keymap[] = {
	{KEY_VOLUMEUP, KEY_TYPE_SHORT_UP | KEY_TYPE_LONG | KEY_TYPE_HOLD,
	 BT_STATUS_LEMUSIC_ALL, MSG_BT_PLAY_VOLUP},
	{KEY_VOLUMEDOWN, KEY_TYPE_SHORT_UP | KEY_TYPE_LONG | KEY_TYPE_HOLD,
	 BT_STATUS_LEMUSIC_ALL, MSG_BT_PLAY_VOLDOWN},
	{KEY_POWER, KEY_TYPE_SHORT_UP, BT_STATUS_LEMUSIC_ALL,
	 MSG_BT_PLAY_PAUSE_RESUME},
	{KEY_NEXTSONG, KEY_TYPE_SHORT_UP, BT_STATUS_LEMUSIC_ALL,
	 MSG_BT_PLAY_NEXT},
	{KEY_PREVIOUSSONG, KEY_TYPE_SHORT_UP, BT_STATUS_LEMUSIC_ALL,
	 MSG_BT_PLAY_PREVIOUS},
	{KEY_RESERVED, 0, 0, 0}
};

static int lemusic_view_proc(u8_t view_id, u8_t msg_id, u32_t msg_data)
{
	switch (msg_id) {
	case MSG_VIEW_CREATE:
#ifdef CONFIG_LED_MANAGER_APP_USAGE
		led_manager_set_display(0, LED_ON, OS_FOREVER, NULL);
		led_manager_set_display(1, LED_OFF, OS_FOREVER, NULL);
#endif
		SYS_LOG_INF("CREATE\n");
		break;
	case MSG_VIEW_DELETE:
#ifdef CONFIG_LED_MANAGER_APP_USAGE
		led_manager_set_display(0, LED_OFF, OS_FOREVER, NULL);
		led_manager_set_display(1, LED_OFF, OS_FOREVER, NULL);
#endif
		SYS_LOG_INF("DELETE\n");
		break;
	case MSG_VIEW_PAINT:
		break;
	}

	return 0;
}

void lemusic_view_init(void)
{
	ui_view_info_t view_info;

	memset(&view_info, 0, sizeof(ui_view_info_t));

	view_info.view_proc = lemusic_view_proc;
	view_info.view_key_map = lemusic_keymap;
	view_info.order = 1;
	view_info.app_id = APP_ID_DESKTOP;

	ui_view_create(LEMUSIC_VIEW, &view_info);

	sys_event_notify(SYS_EVENT_ENTER_LEMUSIC);

	SYS_LOG_INF("ok\n");
}

void lemusic_view_deinit(void)
{
	ui_view_delete(LEMUSIC_VIEW);

	SYS_LOG_INF("ok\n");
}
