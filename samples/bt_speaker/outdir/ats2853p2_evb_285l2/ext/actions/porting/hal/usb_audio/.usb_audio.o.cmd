cmd_ext/actions/porting/hal/usb_audio/usb_audio.o := /opt/csky-elfabiv2/bin/csky-abiv2-elf-gcc -Wp,-MMD,ext/actions/porting/hal/usb_audio/.usb_audio.o.d  -nostdinc -isystem /opt/csky-elfabiv2/bin/../lib/gcc/csky-elfabiv2/6.3.0/include -isystem /opt/csky-elfabiv2/bin/../lib/gcc/csky-elfabiv2/6.3.0/include-fixed -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/kernel/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/boards/csky/ats2853p2_evb  -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/samples/bt_speaker/outdir/ats2853p2_evb_285l2/include/generated -include /home/sky/Work/2853p2_test/2853p2_bqb/sdk/samples/bt_speaker/outdir/ats2853p2_evb_285l2/include/generated/autoconf.h  -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/lib/crypto/tinycrypt/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/hal/csky/csi/csi_core/include/ -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/fs/fat/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/include/utils -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/include/utils/iterator -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/include/utils/stream -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/include/core -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/utils/cbuf/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/system/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/display/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/media/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/audio -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/ota/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/include/al -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/ -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/usb/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/usb/include/usb/class -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/hal/bluetooth/bt_drv/bt_drv_andesc_phoenix -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include  -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/hal/usb_audio -Iext/actions/porting/hal/usb_audio -DKERNEL -D__ZEPHYR__=1 -c -g -std=c99 -Wall -Wformat -Wformat-security -D_FORTIFY_SOURCE=2 -Wno-format-zero-length -Wno-main -ffreestanding -Werror -Os -fdiagnostics-color -fno-asynchronous-unwind-tables -fno-pie -fno-pic -fno-stack-protector -ffunction-sections -fdata-sections -mcpu=ck802 -Os -fshort-enums -fsigned-char -fno-common -fno-delete-null-pointer-checks -Wno-unused-but-set-variable -fno-reorder-functions -fno-defer-pop -Wno-pointer-sign -fno-strict-overflow -Werror=implicit-int    -D"KBUILD_STR(s)=\#s" -D"KBUILD_BASENAME=KBUILD_STR(usb_audio)"  -D"KBUILD_MODNAME=KBUILD_STR(usb_audio)" -c -o ext/actions/porting/hal/usb_audio/usb_audio.o /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/hal/usb_audio/usb_audio.c

source_ext/actions/porting/hal/usb_audio/usb_audio.o := /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/hal/usb_audio/usb_audio.c

deps_ext/actions/porting/hal/usb_audio/usb_audio.o := \
    $(wildcard include/config/property.h) \
    $(wildcard include/config/support/usb/audio/source.h) \
    $(wildcard include/config/usb/audio/device/source/in/ep/addr.h) \
    $(wildcard include/config/nvram/config.h) \
    $(wildcard include/config/usb/device/string/desc/max/len.h) \
    $(wildcard include/config/usb/app/audio/device/sn.h) \
    $(wildcard include/config/usb/app/audio/device/manufacturer.h) \
    $(wildcard include/config/usb/app/audio/device/product.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/logging/sys_log.h \
    $(wildcard include/config/action/log/frame.h) \
    $(wildcard include/config/sys/log/default/level.h) \
    $(wildcard include/config/sys/log/override/level.h) \
    $(wildcard include/config/sys/log.h) \
    $(wildcard include/config/sys/log/ext/hook.h) \
    $(wildcard include/config/sys/log/show/color.h) \
    $(wildcard include/config/sys/log/show/tags.h) \
    $(wildcard include/config/use/rom/log.h) \
    $(wildcard include/config/act/event.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/misc/printk.h \
    $(wildcard include/config/printk.h) \
    $(wildcard include/config/assert.h) \
    $(wildcard include/config/assert/show/file/func.h) \
    $(wildcard include/config/assert/show/file.h) \
    $(wildcard include/config/assert/show/func.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/toolchain.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/toolchain/gcc.h \
    $(wildcard include/config/arm.h) \
    $(wildcard include/config/application/memory.h) \
    $(wildcard include/config/isa/thumb.h) \
    $(wildcard include/config/isa/thumb2.h) \
    $(wildcard include/config/isa/arm.h) \
    $(wildcard include/config/nios2.h) \
    $(wildcard include/config/riscv32.h) \
    $(wildcard include/config/xtensa.h) \
    $(wildcard include/config/mips.h) \
    $(wildcard include/config/arc.h) \
    $(wildcard include/config/x86.h) \
    $(wildcard include/config/csky.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/toolchain/common.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include/inttypes.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include/stdint.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/logging/log_core.h \
    $(wildcard include/config/log.h) \
    $(wildcard include/config/log/default/level.h) \
    $(wildcard include/config/flag.h) \
    $(wildcard include/config/foo/log/level.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/zephyr/types.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/logging/util_loops.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/kernel.h \
    $(wildcard include/config/kernel/debug.h) \
    $(wildcard include/config/coop/enabled.h) \
    $(wildcard include/config/preempt/enabled.h) \
    $(wildcard include/config/num/coop/priorities.h) \
    $(wildcard include/config/num/preempt/priorities.h) \
    $(wildcard include/config/object/tracing.h) \
    $(wildcard include/config/poll.h) \
    $(wildcard include/config/thread/monitor.h) \
    $(wildcard include/config/sys/clock/exists.h) \
    $(wildcard include/config/thread/stack/info.h) \
    $(wildcard include/config/thread/custom/data.h) \
    $(wildcard include/config/errno.h) \
    $(wildcard include/config/cpu/load/stat.h) \
    $(wildcard include/config/cpu/load/debug.h) \
    $(wildcard include/config/thread/timer.h) \
    $(wildcard include/config/main/stack/size.h) \
    $(wildcard include/config/idle/stack/size.h) \
    $(wildcard include/config/isr/stack/size.h) \
    $(wildcard include/config/system/workqueue/stack/size.h) \
    $(wildcard include/config/init/stacks.h) \
    $(wildcard include/config/fp/sharing.h) \
    $(wildcard include/config/sse.h) \
    $(wildcard include/config/tickless/kernel.h) \
    $(wildcard include/config/num/mbox/async/msgs.h) \
    $(wildcard include/config/multithreading.h) \
    $(wildcard include/config/cplusplus.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include/limits.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/linker/sections.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/linker/section_tags.h \
    $(wildcard include/config/xip.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/atomic.h \
    $(wildcard include/config/atomic/operations/builtin.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include/stdbool.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include/errno.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/misc/__assert.h \
    $(wildcard include/config/assert/level.h) \
    $(wildcard include/config/actions/trace.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/misc/dlist.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/misc/slist.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/misc/util.h \
    $(wildcard include/config/myfeature.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/kernel_version.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/drivers/rand32.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/include/kernel_arch_thread.h \
    $(wildcard include/config/cpu/cortex/m.h) \
    $(wildcard include/config/float.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/arch/cpu.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/arch/csky/arch.h \
    $(wildcard include/config/disable/irq/stat.h) \
    $(wildcard include/config/use/rom/timer.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/irq.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/arch/csky/asm_inline.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/arch/csky/asm_inline_gcc.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/arch/csky/irq.h \
    $(wildcard include/config/sys/power/management.h) \
    $(wildcard include/config/kernel/event/logger/sleep.h) \
    $(wildcard include/config/kernel/event/logger/interrupt.h) \
    $(wildcard include/config/gen/sw/isr/table.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/sw_isr_table.h \
    $(wildcard include/config/irq/stat.h) \
    $(wildcard include/config/num/irqs.h) \
    $(wildcard include/config/gen/irq/start/vector.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/arch/csky/sys_io.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/sys_io.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/sys_clock.h \
    $(wildcard include/config/sys/clock/hw/cycles/per/sec.h) \
    $(wildcard include/config/tickless/kernel/time/unit/in/micro/secs.h) \
    $(wildcard include/config/sys/clock/ticks/per/sec.h) \
    $(wildcard include/config/timer/reads/its/frequency/at/runtime.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/kernel/include/kernel_structs.h \
    $(wildcard include/config/stack/sentinel.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include/string.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include/bits/restrict.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/include/kernel_arch_data.h \
    $(wildcard include/config/bootinfo/memory.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/kernel/include/nano_internal.h \
    $(wildcard include/config/timeslicing.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/include/kernel_arch_func.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/system/include/os_common_api.h \
    $(wildcard include/config/user/work/q.h) \
    $(wildcard include/config/msg/send/time/stat.h) \
    $(wildcard include/config/msg/send/time/latency/ms.h) \
    $(wildcard include/config/msg/recv/time/stat.h) \
    $(wildcard include/config/msg/recv/time/latency/ms.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/zephyr.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include/stdio.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/ext_types.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_regs.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_clock.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_reset.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_irq.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_gpio.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_pinmux.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_pm.h \
    $(wildcard include/config/pm/sleep/time/trace.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_adc.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_dma.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_cmu.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_memctrl.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_pmu.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_cache.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_asrc.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_ui.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_timer.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_dsp.h \
    $(wildcard include/config/soc/mapping/psram/addr.h) \
    $(wildcard include/config/dsp.h) \
    $(wildcard include/config/soc/series/andesc/p2.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_regs.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_cmu.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_irq.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_memctrl.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_uart.h \
    $(wildcard include/config/soc/series/andesc.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_spi.h \
    $(wildcard include/config/hosc/clk/mhz.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_atp.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_debug.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_freq.h \
    $(wildcard include/config/soc/sd/use/corepll.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_dvfs.h \
    $(wildcard include/config/soc/dvfs/dynamic/level.h) \
    $(wildcard include/config/soc/dvfs/cpu/idle/low/power.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_boot.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_utils.h \
    $(wildcard include/config/rom/table/entry/addr.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/include/utils/stream/stream.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/include/utils/acts_ringbuf.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include/sys/types.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/include/core/mem_manager.h \
    $(wildcard include/config/app/used/mem/page.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/init.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/device.h \
    $(wildcard include/config/kernel/init/priority/default.h) \
    $(wildcard include/config/device/power/management.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include/stdlib.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include/assert.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/audio/audio_system.h \
    $(wildcard include/config/acts/hrtimer.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/include/utils/timeline.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/hrtimer.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/media/include/media_service.h \
    $(wildcard include/config/bt/manager.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/include/core/msg_manager.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/thread_timer.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/include/al/arithmetic.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/include/al/as_audio_codec.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/include/al/al_storage_io.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/include/al/as_dae.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/include/al/as_dae_setting.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/include/al/as_dae_h.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/include/al/as_dae_h_setting.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/include/al/as_fade_p.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/include/al/as_hfp_speech.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/include/al/as_mix_p.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/include/al/as_res_p.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/include/al/as_res_a_p.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/media/include/media_type.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/include/btservice_api.h \
    $(wildcard include/config/codec.h) \
    $(wildcard include/config/qos.h) \
    $(wildcard include/config/bt/pts/test.h) \
    $(wildcard include/config/bt/lea/pts/test.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/include/btservice_base.h \
    $(wildcard include/config/support/tws/role/change.h) \
    $(wildcard include/config/snoop/link/tws.h) \
    $(wildcard include/config/max/bt/name/len.h) \
    $(wildcard include/config/max/remote/bt/name/len.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/include/btservice_tws_api.h \
    $(wildcard include/config/bt/a2dp/aac.h) \
    $(wildcard include/config/bt/a2dp/ldac.h) \
    $(wildcard include/config/os/low/latency/mode.h) \
    $(wildcard include/config/bt/hfp/tws.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/sdp.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/uuid.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/uuid_non_std.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/conn.h \
    $(wildcard include/config/bt/max/conn.h) \
    $(wildcard include/config/bt/user/phy/update.h) \
    $(wildcard include/config/bt/user/data/len/update.h) \
    $(wildcard include/config/bt/remote/version.h) \
    $(wildcard include/config/bt/conn/param/update/timeout.h) \
    $(wildcard include/config/bt/create/conn/timeout.h) \
    $(wildcard include/config/bt/smp/sc/only.h) \
    $(wildcard include/config/bt/smp/oob/legacy/pair/only.h) \
    $(wildcard include/config/bt/smp.h) \
    $(wildcard include/config/bt/bredr.h) \
    $(wildcard include/config/bt/remote/info.h) \
    $(wildcard include/config/bt/fixed/passkey.h) \
    $(wildcard include/config/bt/smp/app/pairing/accept.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/bluetooth.h \
    $(wildcard include/config/bt/rfcomm.h) \
    $(wildcard include/config/bt/avdtp.h) \
    $(wildcard include/config/bt/hfp/hf.h) \
    $(wildcard include/config/bt/hfp/ag.h) \
    $(wildcard include/config/bt/a2dp.h) \
    $(wildcard include/config/bt/a2dp/src.h) \
    $(wildcard include/config/bt/avrcp.h) \
    $(wildcard include/config/bt/hid.h) \
    $(wildcard include/config/bt/gatt/over/br.h) \
    $(wildcard include/config/bt/static/random/addr.h) \
    $(wildcard include/config/bt/per/adv/rsp.h) \
    $(wildcard include/config/bt/settings.h) \
    $(wildcard include/config/bt/id/max.h) \
    $(wildcard include/config/bt/privacy.h) \
    $(wildcard include/config/bt/ext/adv.h) \
    $(wildcard include/config/bt/rpa/timeout.h) \
    $(wildcard include/config/bt/ext/adv/max/adv/set.h) \
    $(wildcard include/config/bt/per/adv/sync/rsp.h) \
    $(wildcard include/config/bt/per/adv/sync/max.h) \
    $(wildcard include/config/bt/scan/with/identity.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_net/buf.h \
    $(wildcard include/config/net/buf/user/data/size.h) \
    $(wildcard include/config/net/buf/pool/usage.h) \
    $(wildcard include/config/heap/mem/pool/size.h) \
    $(wildcard include/config/net/buf/log.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_stack_os_depend.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/gap.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/addr.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/crypto.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/hci_err.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/audio/common.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/audio/codec.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/include/bt_act_event_id.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/include/bt_manager.h \
    $(wildcard include/config/bt/max/br/conn.h) \
    $(wildcard include/config/bt/controler/bqb.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/include/btservice_api.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/include/bt_manager_ble.h \
    $(wildcard include/config/bt/adv/manager.h) \
    $(wildcard include/config/bt/leatws.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/gatt.h \
    $(wildcard include/config/bt/gatt/caching.h) \
    $(wildcard include/config/bt/settings/ccc/lazy/loading.h) \
    $(wildcard include/config/bt/max/paired.h) \
    $(wildcard include/config/bt/max/br/paired.h) \
    $(wildcard include/config/bt/gatt/auto/discover/ccc.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/att.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/include/bt_manager_pawr.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/include/bt_manager_gatt_over_br.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/include/bt_manager_audio.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/include/bt_manager_config.h \
    $(wildcard include/config/h//.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/usb/include/usb/usb_device.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/drivers/usb/usb_dc.h \
    $(wildcard include/config/usb/aotg/dc/multi/fifo.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/drivers/usb/usb.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/usb/include/usb/usbstruct.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/usb/include/usb/class/usb_hid.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/usb/include/usb/class/usb_audio.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/misc/byteorder.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/hal/usb_audio/usb_hid_inner.h \
    $(wildcard include/config/usb/self/defined/report.h) \
    $(wildcard include/config/hid/basic/functions.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/hal/usb_audio/usb_audio_inner.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/include/usb_audio_hal.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/include/utils/energy_statistics.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/include/core/property_manager.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/audio/audio_policy.h \
    $(wildcard include/config/audio/volume/pa.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/include/audio_hal.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/audio_out.h \
    $(wildcard include/config/spdiftx/use/i2stx/mclk.h) \
    $(wildcard include/config/spdiftx/use/i2stx/mclk/div2.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/audio_common.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/audio_in.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/boards/csky/ats2853p2_evb/board.h \
    $(wildcard include/config/mmc/0.h) \
    $(wildcard include/config/soc/mapping/psram/for/os.h) \
    $(wildcard include/config/soc/mapping/psram.h) \
    $(wildcard include/config/bt/controler/debug/gpio.h) \
    $(wildcard include/config/audio/out/spdiftx/support.h) \
    $(wildcard include/config/audio/in/spdifrx/support.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/media/include/media_effect_param.h \
    $(wildcard include/config/dsp/hfp/version.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/hal/usb_audio/usb_audio_device_desc.h \
    $(wildcard include/config/usb/audio/resolution.h) \
    $(wildcard include/config/usb/sink/uac/mode.h) \
    $(wildcard include/config/usb/audio/device/sink/sam/freq/download.h) \
    $(wildcard include/config/usb/audio/download/channel/num.h) \
    $(wildcard include/config/usb/audio/device/source/sam/freq/upload.h) \
    $(wildcard include/config/usb/audio/upload/channel/num.h) \
    $(wildcard include/config/support/hd/audio/play.h) \
    $(wildcard include/config/usb/audio/sink/hd/resolution.h) \
    $(wildcard include/config/usb/audio/sink/hd/sam/freq/download.h) \
    $(wildcard include/config/usb/audio/device/sink/logicalch01/config.h) \
    $(wildcard include/config/usb/audio/device/sink/logicalch02/config.h) \
    $(wildcard include/config/usb/audio/device/source/logicalch01/config.h) \
    $(wildcard include/config/usb/audio/device/source/logicalch02/config.h) \
    $(wildcard include/config/usb/audio/control/unit.h) \
    $(wildcard include/config/usb/audio/device/bcontrolsize.h) \
    $(wildcard include/config/hid/interrupt/out.h) \
    $(wildcard include/config/usb/app/audio/device/vid.h) \
    $(wildcard include/config/usb/app/audio/device/pid.h) \
    $(wildcard include/config/hid/interrupt/in/ep/addr.h) \
    $(wildcard include/config/hid/interrupt/in/ep/mps.h) \
    $(wildcard include/config/hid/interrupt/ep/interval/fs.h) \
    $(wildcard include/config/hid/interrupt/out/ep/addr.h) \
    $(wildcard include/config/hid/interrupt/out/ep/mps.h) \
    $(wildcard include/config/usb/audio/device/sink/mainch/config.h) \
    $(wildcard include/config/usb/audio/device/sink/out/ep/addr.h) \
    $(wildcard include/config/usb/audio/device/sink/sample/freq/type.h) \
    $(wildcard include/config/usb/audio/device/source/sample/freq/type.h) \
    $(wildcard include/config/hid/interrupt/ep/interval/hs.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/usb/include/usb/usb_common.h \
    $(wildcard include/config/att/one.h) \
    $(wildcard include/config/usb/device/self/powered.h) \
    $(wildcard include/config/att/selfpower.h) \
    $(wildcard include/config/usb/device/remote/wakeup.h) \
    $(wildcard include/config/att/wakeup.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/samples/bt_speaker/outdir/ats2853p2_evb_285l2/include/generated/version.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/nvram_config.h \

ext/actions/porting/hal/usb_audio/usb_audio.o: $(deps_ext/actions/porting/hal/usb_audio/usb_audio.o)

$(deps_ext/actions/porting/hal/usb_audio/usb_audio.o):
