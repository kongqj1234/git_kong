 OUTPUT_FORMAT("elf32-csky-little", "elf32-csky-big", "elf32-csky-little")
IBANK_SIZE = 2K;
MEMORY
{
 FLASH (rx) : ORIGIN = (0x01000000 + 0x0), LENGTH = (1472*1K - 0x0)
 ram_usb_ms_buf (wx) : ORIGIN = 0x00030000, LENGTH = 0x4000
 ram_parser_buf (wx) : ORIGIN = 0x00034000, LENGTH = 0x2000
 ram_fileselector_buf (wx) : ORIGIN = 0x00034000, LENGTH = 0x2000
 ram_asrc0_buf (wx) : ORIGIN = 0x00036000, LENGTH = 0xE00
 ram_sd0_buf (wx) : ORIGIN = 0x00036E00, LENGTH = 0x200
 ram_asrc1_buf (wx) : ORIGIN = 0x00037000, LENGTH = 0x1000
 ram_dsp1 (wx) : ORIGIN = 0x00040000, LENGTH = 0xCF00
 ram_gap_free (wx) : ORIGIN = 0x0004CF00, LENGTH = 0x1800
 ram_bt (wx) : ORIGIN = 0x0004E700, LENGTH = 0x10500
 ram_bt_bss (wx) : ORIGIN = 0x0005ec00, LENGTH = 0x1400
 ram_dsp (wx) : ORIGIN = 0x00060000, LENGTH = 128K
 ram_act_overlay (wx) : ORIGIN = 0x00073C00, LENGTH = 0x3A04
 SRAM (wx) : ORIGIN = (0x40000 + 256K), LENGTH = ((((((0x40000 + 368 * 1K - 14K) - 4096) - 0x80) - 0x10) - 0x3200) - (0x40000 + 256K))
 ram_func (wx) : ORIGIN = (((((0x40000 + 368 * 1K - 14K) - 4096) - 0x80) - 0x10) - 0x3200), LENGTH = 0x3200
 ram_bootinfo (wx) : ORIGIN = ((((0x40000 + 368 * 1K - 14K) - 4096) - 0x80) - 0x10), LENGTH = 0x10
 ram_esd_data (wx) : ORIGIN = (((0x40000 + 368 * 1K - 14K) - 4096) - 0x80), LENGTH = 0x80
 ram_trace_printbuf (wx) : ORIGIN = ((0x40000 + 368 * 1K - 14K) - 4096), LENGTH = 4096
 ram_mpool (wx) : ORIGIN = (0x40000 + 368 * 1K - 14K), LENGTH = 14K
 ram_psram_dcache (wx) : ORIGIN = 0x68000000, LENGTH = 0x8000
 IDT_LIST (wx) : ORIGIN = 0xFFFFF7FF, LENGTH = 2K
}
SECTIONS
    {
   
 _image_rom_start = (0x01000000 + 0x0);
    text :
 {
 . = 0x0;
 KEEP(*(.img_header))
 KEEP(*(SORT(".buildinfo.*")))
 _vector_start = .;
 . = 0x400;
 KEEP(*(.exp_table))
 KEEP(*(".exp_table.*"))
 KEEP(*(.gnu.linkonce.irq_vector_table))
 KEEP(*(.openocd_dbg))
 KEEP(*(".openocd_dbg.*"))

 KEEP(*(.kinetis_flash_config))
 KEEP(*(".kinetis_flash_config.*"))
 KEEP(*(.gnu.linkonce.sw_isr_table))
 _vector_end = .;
 _image_text_start = .;
 *(.text)
 *(".text.*")
 *(.gnu.linkonce.t.*)
 } > FLASH
 _image_text_end = .;
 initlevel () : ALIGN_WITH_INPUT
 {
  __device_init_start = .; __device_PRE_KERNEL_1_start = .; KEEP(*(SORT(.init_PRE_KERNEL_1[0-9]))); KEEP(*(SORT(.init_PRE_KERNEL_1[1-9][0-9]))); __device_PRE_KERNEL_2_start = .; KEEP(*(SORT(.init_PRE_KERNEL_2[0-9]))); KEEP(*(SORT(.init_PRE_KERNEL_2[1-9][0-9]))); __device_POST_KERNEL_start = .; KEEP(*(SORT(.init_POST_KERNEL[0-9]))); KEEP(*(SORT(.init_POST_KERNEL[1-9][0-9]))); __device_APPLICATION_start = .; KEEP(*(SORT(.init_APPLICATION[0-9]))); KEEP(*(SORT(.init_APPLICATION[1-9][0-9]))); __device_init_end = .;
 } > FLASH
 initlevel_error () : ALIGN_WITH_INPUT
 {
  KEEP(*(SORT(.init_[_A-Z0-9]*)))
 }
 ASSERT(SIZEOF(initlevel_error) == 0, "Undefined initialization levels used.")
 initshell () : ALIGN_WITH_INPUT
 {
  __shell_cmd_start = .; KEEP(*(".shell_*")); __shell_cmd_end = .;
 } > FLASH
 devconfig () :
 {
  __devconfig_start = .;
  *(".devconfig.*")
  KEEP(*(SORT(".devconfig*")))
  __devconfig_end = .;
 } > FLASH
 net_l2 () :
 {
  __net_l2_start = .;
  *(".net_l2.init")
  KEEP(*(SORT(".net_l2.init*")))
  __net_l2_end = .;
 } > FLASH
 _bt_channels_area : ALIGN_WITH_INPUT SUBALIGN(4)
 {
  _bt_l2cap_fixed_chan_list_start = .;
  KEEP(*(SORT("._bt_l2cap_fixed_chan.static.*")))
  _bt_l2cap_fixed_chan_list_end = .;
 } > FLASH
 _bt_br_channels_area : ALIGN_WITH_INPUT SUBALIGN(4)
 {
  _bt_l2cap_br_fixed_chan_list_start = .;
  KEEP(*(SORT("._bt_l2cap_br_fixed_chan.static.*")))
  _bt_l2cap_br_fixed_chan_list_end = .;
 } > FLASH
 _bt_gatt_over_br_user_info_area : ALIGN_WITH_INPUT SUBALIGN(4)
 {
  _bt_gatt_over_br_user_info_list_start = .;
  KEEP(*(SORT("._bt_gatt_over_br_user_info.static.*")))
  _bt_gatt_over_br_user_info_list_end = .;
 } > FLASH
 _bt_services_area : ALIGN_WITH_INPUT SUBALIGN(4)
 {
  _bt_gatt_service_static_list_start = .;
  KEEP(*(SORT("._bt_gatt_service_static.static.*")))
  _bt_gatt_service_static_list_end = .;
 } > FLASH
    rodata :
 {
 *(.rodata)
 *(".rodata.*")
 KEEP(*(.rom_import_api_table))
 KEEP(*(.rom_fixable_api_table))
 *(.gnu.linkonce.r.*)
 *(.dsp_code)
    . = ALIGN(4);
    __keymap_start = .;
    KEEP(*(SORT(".keymap.*")))
    __keymap_end = .;
    . = ALIGN(4);
    crash_dump_start = .;
    KEEP(*(SORT(.crash_dump_[_A-Z0-9]*)))
    crash_dump_end = .;
    . = ALIGN(4);
    effect_info_start = .;
    KEEP(*(.audio_effect_info))
    effect_info_end = .;
    . = ALIGN(4);
    media_ctrl_start = .;
    KEEP(*(.media_info))
    media_ctrl_end = .;
    __app_entry_table = .;
    KEEP(*(.app_entry))
    __app_entry_end = .;
    __service_entry_table = .;
    KEEP(*(.service_entry))
    __service_entry_end = .;
    __stream_entry_table = .;
    KEEP(*(.stream_entry))
    __stream_entry_end = .;
    __iterator_entry_table = .;
    KEEP(*(.iterator_entry))
    __iterator_entry_end = .;
 . = ALIGN(4);
 __desktop_plugin_entry_table = .;
 KEEP(*(.desktop_plugin_entry))
 __desktop_plugin_entry_end = .;
    a2dp_codec_start = .;
    KEEP(*(.a2dp_codec_info))
    a2dp_codec_end = .;
 __log_const_start = .;
 KEEP(*(SORT(.log_const_*)));
 __log_const_end = .;
        . = ALIGN(4);
     __overlay_table = .;
     LONG(0x4c564f53)
     LONG(7)
 LONG(0x70766177)
 LONG(0);
 LONG(0);
 LONG(0);
 LONG(ABSOLUTE(ADDR(.overlay.data.apwav)));
 LONG(SIZEOF(.overlay.data.apwav));
 LONG(LOADADDR(.overlay.data.apwav));
 LONG(ABSOLUTE(ADDR(.overlay.bss.apwav)));
 LONG(SIZEOF(.overlay.bss.apwav));
 LONG(0x7033706d)
 LONG(0);
 LONG(0);
 LONG(0);
 LONG(ABSOLUTE(ADDR(.overlay.data.apmp3)));
 LONG(SIZEOF(.overlay.data.apmp3));
 LONG(LOADADDR(.overlay.data.apmp3));
 LONG(ABSOLUTE(ADDR(.overlay.bss.apmp3)));
 LONG(SIZEOF(.overlay.bss.apmp3));
 LONG(0x70337077)
 LONG(0);
 LONG(0);
 LONG(0);
 LONG(ABSOLUTE(ADDR(.overlay.data.apape)));
 LONG(SIZEOF(.overlay.data.apape));
 LONG(LOADADDR(.overlay.data.apape));
 LONG(ABSOLUTE(ADDR(.overlay.bss.apape)));
 LONG(SIZEOF(.overlay.bss.apape));
 LONG(0x70337088)
 LONG(0);
 LONG(0);
 LONG(0);
 LONG(ABSOLUTE(ADDR(.overlay.data.apwma)));
 LONG(SIZEOF(.overlay.data.apwma));
 LONG(LOADADDR(.overlay.data.apwma));
 LONG(ABSOLUTE(ADDR(.overlay.bss.apwma)));
 LONG(SIZEOF(.overlay.bss.apwma));
 LONG(0x70337099)
 LONG(0);
 LONG(0);
 LONG(0);
 LONG(ABSOLUTE(ADDR(.overlay.data.apfla)));
 LONG(SIZEOF(.overlay.data.apfla));
 LONG(LOADADDR(.overlay.data.apfla));
 LONG(ABSOLUTE(ADDR(.overlay.bss.apfla)));
 LONG(SIZEOF(.overlay.bss.apfla));
 LONG(0x70613488)
 LONG(0);
 LONG(0);
 LONG(0);
 LONG(ABSOLUTE(ADDR(.overlay.data.apaac)));
 LONG(SIZEOF(.overlay.data.apaac));
 LONG(LOADADDR(.overlay.data.apaac));
 LONG(ABSOLUTE(ADDR(.overlay.bss.apaac)));
 LONG(SIZEOF(.overlay.bss.apaac));
 LONG(0x656774);
 LONG(0);
 LONG(0);
 LONG(0);
 LONG(ABSOLUTE(ADDR(_ACTDATA_SECTION_NAME)));
 LONG(SIZEOF(_ACTDATA_SECTION_NAME));
 LONG(LOADADDR(_ACTDATA_SECTION_NAME));
 LONG(ABSOLUTE(ADDR(_ACTBSS_SECTION_NAME)));
 LONG(SIZEOF(_ACTBSS_SECTION_NAME));
 . = ALIGN(4);
 . = ALIGN(4);
 } > FLASH
 _image_rom_end = .;
    __data_rom_start = .;
 __btcon_ramfuc_rom_start = LOADADDR(BTCON_ROM);
 _image_text_ramfunc_rom_start = LOADADDR(RAM_FUNCTION);
   
   
    datas : ALIGN_WITH_INPUT
 {
 _image_ram_start = .;
 __data_ram_start = .;
    *(EXCLUDE_FILE (*libdecencsbc.a:* *libdecsbc.a:* *libdeca13.a:* *libdecape.a:* *libdecflac.a:* *libdecamr.a:* *libdecwav.a:* *libdecmp3.a:* *libdecw13.a:* *libdecfla.a:* *lib_k1_act_d.a:* *libencamr.a:* *libwav.a:* *lib_k1_wav_p.a:* *lib_k1_w13_p.a:* *lib_k1_ape_p.a:* *lib_k1_mp3_p.a:* *lib_k1_fla_p.a:* *libkshow.a:* *libbtdrv.a:* *libencpp.a:* *libencopus.a:* *libencspeex.a:* *libdnoise.a:* *libresample.a:*) .data)
    *(EXCLUDE_FILE (*libdecencsbc.a:* *libdecsbc.a:* *libdeca13.a:* *libdecape.a:* *libdecflac.a:* *libdecamr.a:* *libdecwav.a:* *libdecmp3.a:* *libdecw13.a:* *libdecfla.a:* *lib_k1_act_d.a:* *libencamr.a:* *libwav.a:* *lib_k1_wav_p.a:* *lib_k1_w13_p.a:* *lib_k1_ape_p.a:* *lib_k1_mp3_p.a:* *lib_k1_fla_p.a:* *libkshow.a:* *libbtdrv.a:* *libencpp.a:* *libencopus.a:* *libencspeex.a:* *libdnoise.a:* *libresample.a:*) .data.*)
 } > SRAM AT> FLASH
 _static_thread_area () : ALIGN_WITH_INPUT SUBALIGN(4)
 {
  _static_thread_data_list_start = .;
  KEEP(*(SORT("._static_thread_data.static.*")))
  _static_thread_data_list_end = .;
 } > SRAM AT> FLASH
 _k_timer_area () : ALIGN_WITH_INPUT SUBALIGN(4)
 {
  _k_timer_list_start = .;
  KEEP(*(SORT("._k_timer.static.*")))
  _k_timer_list_end = .;
 } > SRAM AT> FLASH
 _k_mem_slab_area () : ALIGN_WITH_INPUT SUBALIGN(4)
 {
  _k_mem_slab_list_start = .;
  KEEP(*(SORT("._k_mem_slab.static.*")))
  _k_mem_slab_list_end = .;
 } > SRAM AT> FLASH
 _k_mem_pool_area () : ALIGN_WITH_INPUT SUBALIGN(4)
 {
  KEEP(*(SORT("._k_memory_pool.struct*")))
  _k_mem_pool_list_start = .;
  KEEP(*(SORT("._k_mem_pool.static.*")))
  _k_mem_pool_list_end = .;
 } > SRAM AT> FLASH
 _k_sem_area () : ALIGN_WITH_INPUT SUBALIGN(4)
 {
  _k_sem_list_start = .;
  KEEP(*(SORT("._k_sem.static.*")))
  _k_sem_list_end = .;
 } > SRAM AT> FLASH
 _k_mutex_area () : ALIGN_WITH_INPUT SUBALIGN(4)
 {
  _k_mutex_list_start = .;
  KEEP(*(SORT("._k_mutex.static.*")))
  _k_mutex_list_end = .;
 } > SRAM AT> FLASH
 _k_alert_area () : ALIGN_WITH_INPUT SUBALIGN(4)
 {
  _k_alert_list_start = .;
  KEEP(*(SORT("._k_alert.static.*")))
  _k_alert_list_end = .;
 } > SRAM AT> FLASH
 _k_queue_area () : ALIGN_WITH_INPUT SUBALIGN(4)
 {
  _k_queue_list_start = .;
  KEEP(*(SORT("._k_queue.static.*")))
  _k_queue_list_end = .;
 } > SRAM AT> FLASH
 _k_stack_area () : ALIGN_WITH_INPUT SUBALIGN(4)
 {
  _k_stack_list_start = .;
  KEEP(*(SORT("._k_stack.static.*")))
  _k_stack_list_end = .;
 } > SRAM AT> FLASH
 _k_msgq_area () : ALIGN_WITH_INPUT SUBALIGN(4)
 {
  _k_msgq_list_start = .;
  KEEP(*(SORT("._k_msgq.static.*")))
  _k_msgq_list_end = .;
 } > SRAM AT> FLASH
 _k_mbox_area () : ALIGN_WITH_INPUT SUBALIGN(4)
 {
  _k_mbox_list_start = .;
  KEEP(*(SORT("._k_mbox.static.*")))
  _k_mbox_list_end = .;
 } > SRAM AT> FLASH
 _k_pipe_area () : ALIGN_WITH_INPUT SUBALIGN(4)
 {
  _k_pipe_list_start = .;
  KEEP(*(SORT("._k_pipe.static.*")))
  _k_pipe_list_end = .;
 } > SRAM AT> FLASH
 _k_work_area () : ALIGN_WITH_INPUT SUBALIGN(4)
 {
  _k_work_list_start = .;
  KEEP(*(SORT("._k_work.static.*")))
  _k_work_list_end = .;
 } > SRAM AT> FLASH
 _k_task_list () : ALIGN_WITH_INPUT SUBALIGN(4)
 {
  _k_task_list_start = .;
  *(._k_task_list.public.*)
  *(._k_task_list.private.*)
  _k_task_list_idle_start = .;
  *(._k_task_list.idle.*)
  KEEP(*(SORT("._k_task_list*")))
  _k_task_list_end = .;
 } > SRAM AT> FLASH
 _k_event_list () : ALIGN_WITH_INPUT SUBALIGN(4)
 {
  _k_event_list_start = .;
  *(._k_event_list.event.*)
  KEEP(*(SORT("._k_event_list*")))
  _k_event_list_end = .;
 } > SRAM AT> FLASH
 _k_memory_pool () : ALIGN_WITH_INPUT SUBALIGN(4)
 {
  *(._k_memory_pool.struct*)
  KEEP(*(SORT("._k_memory_pool.struct*")))
  _k_mem_pool_start = .;
  *(._k_memory_pool.*)
  KEEP(*(SORT("._k_memory_pool*")))
  _k_mem_pool_end = .;
 } > SRAM AT> FLASH
 _net_buf_pool_area () : ALIGN_WITH_INPUT SUBALIGN(4)
 {
  _net_buf_pool_list = .;
  KEEP(*(SORT("._net_buf_pool.static.*")))
  _net_buf_pool_list_end = .;
 } > SRAM AT> FLASH
 net_if () : ALIGN_WITH_INPUT SUBALIGN(4)
 {
  __net_if_start = .;
  *(".net_if.*")
  KEEP(*(SORT(".net_if.*")))
  __net_if_end = .;
 } > SRAM AT> FLASH
 net_if_event () : ALIGN_WITH_INPUT SUBALIGN(4)
 {
  __net_if_event_start = .;
  *(".net_if_event.*")
  KEEP(*(SORT(".net_if_event.*")))
  __net_if_event_end = .;
 } > SRAM AT> FLASH
 net_l2_data () : ALIGN_WITH_INPUT SUBALIGN(4)
 {
  __net_l2_data_start = .;
  *(".net_l2.data")
  KEEP(*(SORT(".net_l2.data*")))
  __net_l2_data_end = .;
 } > SRAM AT> FLASH
 usb_descriptor () : ALIGN_WITH_INPUT SUBALIGN(1)
 {
  __usb_descriptor_start = .;
  *(".usb.descriptor")
  KEEP(*(SORT(".usb.descriptor*")))
  __usb_descriptor_end = .;
 } > SRAM AT> FLASH
 usb_data () : ALIGN_WITH_INPUT SUBALIGN(1)
 {
  __usb_data_start = .;
  *(".usb.data")
  KEEP(*(SORT(".usb.data*")))
  __usb_data_end = .;
 } > SRAM AT> FLASH
    __data_ram_end = .;
 BTCON_FIXBSS (NOLOAD) : ALIGN_WITH_INPUT
 {
  . = ALIGN(4);
  __app_bss_start = .;
  __app_bss_end = .;
        *(.bthost.noinit.stack*)
  __btcon_host_bss_start = .;
  *(.bthost.bss*)
  *(.BT_MANAGER_BSS*)
  __btcon_host_bss_end = .;
 } > ram_bt
 OTA_BSS (NOLOAD) : ALIGN_WITH_INPUT
 {
  . = ALIGN(4);
  *(.otabss*)
 } > ram_dsp
 __mpu_ram_protect_start = .;
 heap (NOLOAD) : ALIGN_WITH_INPUT
 {
  . = ALIGN(4);
  __heap_start = .;
  . = LENGTH(ram_mpool);
  __heap_end = .;
 } > ram_mpool
 BTCON_ROM : ALIGN_WITH_INPUT
 {
  . = ALIGN(4);
  __btcon_ramfunc_start = .;
  KEEP(*(.BTCON_ROM_TEXT))
  KEEP(*(.BTCON_ROM_RODATA))
  __btcon_ramfunc_end = .;
 } > ram_bt AT> FLASH
 __mpu_ram_protect_end = .;
 WOOFER_BSS (NOLOAD) : ALIGN_WITH_INPUT
 {
  . = ALIGN(4);
  *(.MEDIA_DAE_BSS*)
 } > ram_gap_free
 OVERLAY : NOCROSSREFS
 {
  .overlay.data.apfla {
   *lib_k1_fla_p.a:*(.data .data.*)
  }
  .overlay.data.apwma {
   *lib_k1_w13_p.a:*(.data .data.*)
  }
  .overlay.data.apape {
   *lib_k1_ape_p.a:*(.data .data.*)
  }
  .overlay.data.apmp3 {
   *lib_k1_mp3_p.a:*(.data .data.*)
  }
  .overlay.data.apwav {
   *lib_k1_wav_p.a:*(.data .data.*)
  }
  .overlay.data.apaac {
   *lib_k1_a13_p.a:*(.data .data.*)
  }
 } > SRAM AT> FLASH
    _ACTDATA_SECTION_NAME : ALIGN_WITH_INPUT
    {
  *lib_k1_act_d.a:*(.data .data.*)
  *libresample.a:*(.data .data.*)
    } > SRAM AT> FLASH
    _DSPBSS_SECTION_NAME (NOLOAD) : ALIGN_WITH_INPUT
    {
  KEEP(*(SORT(".decoderbss.*")))
  KEEP(*(.decsbcbss.*))
  KEEP(*(.encsbcbss.*))
  *(".csbbss*")
    }> SRAM
    _NAVBSS_SECTION_NAME (NOLOAD) : ALIGN_WITH_INPUT
    {
  *(".navbss*")
    }> SRAM
    _DSPSBCUNUSED_SECTION_NAME (NOLOAD) : ALIGN_WITH_INPUT
    {
    }> SRAM
 OVERLAY : NOCROSSREFS
 {
  .overlay.bss.share4 {
   __share4_media_ram_start = .;
    KEEP(*(.DSP_SHARE4_MEDIA_RAM*))
   __share4_media_ram_end = .;
  }
  .overlay.bss.snoop {
   KEEP(*(.BT_TWS_OBSERVER_BSS*))
  }
    } > ram_gap_free AT> FLASH
    bss (NOLOAD) : ALIGN_WITH_INPUT
 {
        . = ALIGN(4);
 __bss_start = .;
 __btcon_rom_bss_start = .;
        KEEP(*(.bss.puppet_data))
 __btcon_rom_bss_end = ALIGN(4);
    *(EXCLUDE_FILE (*libdecencsbc.a:* *libdeca13.a:* *libdecape.a:* *libdecflac.a:* *libdecamr.a:* *libdecwav.a:* *libdecmp3.a:* *libdecw13.a:* *lib_k1_act_d.a:* *libencamr.a:* *libwav.a:* *lib_k1_wav_p.a:* *lib_k1_w13_p.a:* *lib_k1_ape_p.a:* *lib_k1_mp3_p.a:* *lib_k1_fla_p.a:* *lib_k1_a13_p.a:* *libkshow.a:* *libencpp.a:* *libencopus.a:* *libencspeex.a:* *libdnoise.a:* *libCSpotter_16k24d.a:* *libresample.a:*) .bss)
    *(EXCLUDE_FILE (*libdecencsbc.a:* *libdeca13.a:* *libdecape.a:* *libdecflac.a:* *libdecamr.a:* *libdecwav.a:* *libdecmp3.a:* *libdecw13.a:* *lib_k1_act_d.a:* *libencamr.a:* *libwav.a:* *lib_k1_wav_p.a:* *lib_k1_w13_p.a:* *lib_k1_ape_p.a:* *lib_k1_mp3_p.a:* *lib_k1_fla_p.a:* *lib_k1_a13_p.a:* *libkshow.a:* *libencpp.a:* *libencopus.a:* *libencspeex.a:* *libdnoise.a:* *libCSpotter_16k24d.a:* *libresample.a:*) .bss.*)
    *(EXCLUDE_FILE (*libdecencsbc.a:* *libdeca13.a:* *libdecape.a:* *libdecflac.a:* *libdecamr.a:* *libdecwav.a:* *libdecmp3.a:* *libdecw13.a:* *lib_k1_act_d.a:* *libencamr.a:* *libwav.a:* *lib_k1_wav_p.a:* *lib_k1_w13_p.a:* *lib_k1_ape_p.a:* *lib_k1_mp3_p.a:* *lib_k1_fla_p.a:* *lib_k1_a13_p.a:* *libkshow.a:* *libencpp.a:* *libencopus.a:* *libencspeex.a:* *libdnoise.a:* *libCSpotter_16k24d.a:* *libresample.a:*) .scommon)
    *(EXCLUDE_FILE (*libdecencsbc.a:* *libdeca13.a:* *libdecape.a:* *libdecflac.a:* *libdecamr.a:* *libdecwav.a:* *libdecmp3.a:* *libdecw13.a:* *lib_k1_act_d.a:* *libencamr.a:* *libwav.a:* *lib_k1_wav_p.a:* *lib_k1_w13_p.a:* *lib_k1_ape_p.a:* *lib_k1_mp3_p.a:* *lib_k1_fla_p.a:* *lib_k1_a13_p.a:* *libkshow.a:* *libencpp.a:* *libencopus.a:* *libencspeex.a:* *libdnoise.a:* *libCSpotter_16k24d.a:* *libresample.a:*) COMMON)
    KEEP(*libdecencsbc.a:*(.bss .bss.* .scommon COMMON))
 . = ALIGN(16);
 __share_media_ram_start = .;
  KEEP(*(.DSP_SHARE_MEDIA_RAM*))
 __share_media_ram_end = .;
 KEEP(*(.DSP_INNER_RAM*))
 KEEP(*(.DSP_SHARE_RAM*))
 KEEP(*(.MBOX_MSGS_BSS*))
 __bss_end = ALIGN(4);
 } > SRAM AT> SRAM
    noinit (NOLOAD) :
        {
        *(.bottom_of_image_ram)
        *(.bottom_of_image_ram.*)
        } > SRAM
 OVERLAY : NOCROSSREFS
 {
  .overlay.bss.diskio {
         KEEP(*(.diskio.cache.pool*))
         KEEP(*(.diskio.cache.stack*))
  }
  .overlay.bss.usbscan {
         KEEP(*(.usb.scan.bss*))
  }
 } > ram_usb_ms_buf AT> FLASH
 OVERLAY : NOCROSSREFS
 {
  .overlay.bss.apfla {
   *lib_k1_fla_p.a:*(.bss .bss.* .scommon COMMON)
  }
  .overlay.bss.apwma {
   *lib_k1_w13_p.a:*(.bss .bss.* .scommon COMMON)
  }
  .overlay.bss.apape {
   *lib_k1_ape_p.a:*(.bss .bss.* .scommon COMMON)
  }
  .overlay.bss.apmp3 {
   *lib_k1_mp3_p.a:*(.bss .bss.* .scommon COMMON)
  }
  .overlay.bss.apwav {
   *lib_k1_wav_p.a:*(.bss .bss.* .scommon COMMON)
  }
  .overlay.bss.apaac {
   *lib_k1_a13_p.a:*(.bss .bss.* .scommon COMMON)
  }
 } > ram_usb_ms_buf
   _ACTBSS_SECTION_NAME (NOLOAD) :
    {
  KEEP(*(SORT(".actbss.*")))
  KEEP(*lib_k1_act_d.a:*(.bss .bss.* .scommon COMMON))
  *libresample.a:*(.bss .bss.* .scommon COMMON)
    } > SRAM
    noinit (NOLOAD) : ALIGN_WITH_INPUT
    {
        *(.noinit)
        *(".noinit.*")
    }> SRAM
    __share2_media_ram_start = ORIGIN(ram_usb_ms_buf);
    __share3_media_ram_start = ORIGIN(ram_parser_buf);
    _PARSER_BSS_SECTION_NAME (NOLOAD) : ALIGN_WITH_INPUT
    {
        *(.parserbss.*)
        *(.lcmusicbss.*)
        KEEP(*(.DSP_SHARE3_MEDIA_RAM*))
    } > ram_parser_buf
    _ASRC_BSS_SECTION_NAME (NOLOAD) : ALIGN_WITH_INPUT
    {
     KEEP(*(SORT(".stackservicenoinit.*")))
    } > ram_asrc0_buf
    _SRV_BSS_SECTION (NOLOAD) : ALIGN_WITH_INPUT
    {
        KEEP(*(.AUDIO_TRACK_RELOAD_RAM*))
        KEEP(*(.MEDIA_CODEC_STACK_RAM*))
        KEEP(*(SORT(".stacknoinit.*")))
        *(.tracetempbuf.*)
        *(.lcmusicfullname*)
    } > ram_asrc1_buf
    _FILESELECTOR_BSS_SECTION_NAME (NOLOAD) : ALIGN_WITH_INPUT
    {
        *(.lcmusicname.*)
    } > ram_fileselector_buf
    _TRACE_PRINTBUF_SECTION_NAME (NOLOAD) : ALIGN_WITH_INPUT
    {
        *(.traceprintbuf.*)
    } > ram_trace_printbuf
    __ram_mpool0_start = ORIGIN(ram_mpool);
    __ram_mpool0_size = LENGTH(ram_mpool);
    __ram_mpool0_num = (LENGTH(ram_mpool) + IBANK_SIZE - 1) / IBANK_SIZE;
 ASSERT((LENGTH(ram_mpool) == (__ram_mpool0_num * IBANK_SIZE)), "PAGE POOL SIZE must be alligned with IBANK_SIZE")
 ASSERT(!(ORIGIN(ram_mpool) & (IBANK_SIZE - 1)), "PAGE POOL start address must be alligned with IBANK_SIZE")
    __ram_dsp_start = ORIGIN(ram_dsp);
    __ram_dsp_size = LENGTH(ram_dsp);
 RAM_FUNCTION : ALIGN_WITH_INPUT
 {
  . = ALIGN(4);
  _image_text_ramfunc_start = .;
  *(.top_of_image_ram)
  *(.top_of_image_ram.*)
  KEEP(*(SORT(".coredata.*")))
  KEEP(*(SORT(".ramfunc.*")))
  _image_text_ramfunc_end = .;
 } > ram_func AT> FLASH
    .RAM_ESD_DATA (NOLOAD) : {
        *(.ESD_DATA*)
    } > ram_esd_data
    .RAM_BOOTINFO_DATA (NOLOAD) : {
        *(.BOOTINFO_DATA*)
    } > ram_bootinfo
 __ramfunc_ram_start = .;
 __ramfunc_ram_end = .;
    __ramfunc_rom_start = 0;
    .BTCON_MEMPOOL (NOLOAD) : ALIGN_WITH_INPUT {
        *(.BTCON_MEMPOOL*)
        *(.BTCON_TO_HOST_BUF*)
        __btcon_host_buf_start = .;
        *(.bthost_bss*)
        KEEP(*(SORT("._bt_buf_pool.noinit.*")))
        *(.btcon.noinit.stack*)
        __btcon_host_buf_end = .;
    } > ram_psram_dcache
 _image_ram_end = .;
    _end = .;
   
.intList :
{
 KEEP(*(.irq_info))
 LONG((__INT_LIST_END__ - __INT_LIST_START__) / __ISR_LIST_SIZEOF)
 __INT_LIST_START__ = .;
 KEEP(*(.intList))
 __INT_LIST_END__ = .;
} > IDT_LIST
 ROM_END : ALIGN_WITH_INPUT
 {
 } > ram_func AT> FLASH
  _image_flash_rom_size = LOADADDR(ROM_END) - _image_rom_start;
}
