cmd_src/system_app/system_app_init_input.o := /opt/csky-elfabiv2/bin/csky-abiv2-elf-gcc -Wp,-MMD,src/system_app/.system_app_init_input.o.d  -nostdinc -isystem /opt/csky-elfabiv2/bin/../lib/gcc/csky-elfabiv2/6.3.0/include -isystem /opt/csky-elfabiv2/bin/../lib/gcc/csky-elfabiv2/6.3.0/include-fixed -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/kernel/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/boards/csky/ats2853p2_evb  -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/samples/bt_speaker/outdir/ats2853p2_evb_285l2/include/generated -include /home/sky/Work/2853p2_test/2853p2_bqb/sdk/samples/bt_speaker/outdir/ats2853p2_evb_285l2/include/generated/autoconf.h  -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/lib/crypto/tinycrypt/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/hal/csky/csi/csi_core/include/ -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/fs/fat/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/include/utils -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/include/utils/iterator -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/include/utils/stream -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/include/core -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/utils/cbuf/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/system/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/display/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/media/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/audio -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/ota/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/include/al -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/ -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/usb/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/usb/include/usb/class -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/hal/bluetooth/bt_drv/bt_drv_andesc_phoenix -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include  -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/samples/bt_speaker/src/system_app -Isrc/system_app -DKERNEL -D__ZEPHYR__=1 -c -g -std=c99 -Wall -Wformat -Wformat-security -D_FORTIFY_SOURCE=2 -Wno-format-zero-length -Wno-main -ffreestanding -Werror -Os -fdiagnostics-color -fno-asynchronous-unwind-tables -fno-pie -fno-pic -fno-stack-protector -ffunction-sections -fdata-sections -mcpu=ck802 -Os -fshort-enums -fsigned-char -fno-common -fno-delete-null-pointer-checks -Wno-unused-but-set-variable -fno-reorder-functions -fno-defer-pop -Wno-pointer-sign -fno-strict-overflow -Werror=implicit-int   -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/samples/bt_speaker/src/include   -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/drivers   -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/samples/bt_speaker/src/tool/    -D"KBUILD_STR(s)=\#s" -D"KBUILD_BASENAME=KBUILD_STR(system_app_init_input)"  -D"KBUILD_MODNAME=KBUILD_STR(system_app_init_input)" -c -o src/system_app/system_app_init_input.o /home/sky/Work/2853p2_test/2853p2_bqb/sdk/samples/bt_speaker/src/system_app/system_app_init_input.c

source_src/system_app/system_app_init_input.o := /home/sky/Work/2853p2_test/2853p2_bqb/sdk/samples/bt_speaker/src/system_app/system_app_init_input.c

deps_src/system_app/system_app_init_input.o := \
    $(wildcard include/config/esd/manager.h) \
    $(wildcard include/config/input/manager.h) \
    $(wildcard include/config/play/keytone.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/misc/util.h \
    $(wildcard include/config/myfeature.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/zephyr/types.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include/stdint.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include/stdbool.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/ext_types.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/sys_io.h \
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
    $(wildcard include/config/printk.h) \
    $(wildcard include/config/fp/sharing.h) \
    $(wildcard include/config/x86.h) \
    $(wildcard include/config/sse.h) \
    $(wildcard include/config/tickless/kernel.h) \
    $(wildcard include/config/num/mbox/async/msgs.h) \
    $(wildcard include/config/multithreading.h) \
    $(wildcard include/config/cplusplus.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include/limits.h \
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
    $(wildcard include/config/csky.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/toolchain/common.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/linker/sections.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/linker/section_tags.h \
    $(wildcard include/config/xip.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/atomic.h \
    $(wildcard include/config/atomic/operations/builtin.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include/errno.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/misc/__assert.h \
    $(wildcard include/config/assert.h) \
    $(wildcard include/config/assert/level.h) \
    $(wildcard include/config/actions/trace.h) \
    $(wildcard include/config/assert/show/file/func.h) \
    $(wildcard include/config/assert/show/file.h) \
    $(wildcard include/config/assert/show/func.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/misc/printk.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include/inttypes.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/misc/dlist.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/misc/slist.h \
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
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/sys_clock.h \
    $(wildcard include/config/sys/clock/hw/cycles/per/sec.h) \
    $(wildcard include/config/tickless/kernel/time/unit/in/micro/secs.h) \
    $(wildcard include/config/sys/clock/ticks/per/sec.h) \
    $(wildcard include/config/timer/reads/its/frequency/at/runtime.h) \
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
    $(wildcard include/config/bootinfo/memory.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_utils.h \
    $(wildcard include/config/rom/table/entry/addr.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/include/core/mem_manager.h \
    $(wildcard include/config/app/used/mem/page.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/include/core/msg_manager.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/system/include/os_common_api.h \
    $(wildcard include/config/user/work/q.h) \
    $(wildcard include/config/msg/send/time/stat.h) \
    $(wildcard include/config/msg/send/time/latency/ms.h) \
    $(wildcard include/config/msg/recv/time/stat.h) \
    $(wildcard include/config/msg/recv/time/latency/ms.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/zephyr.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/system/include/sys_monitor.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/thread_timer.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/system/include/sys_wakelock.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/display/include/ui_manager.h \
    $(wildcard include/config/seg/led/manager.h) \
    $(wildcard include/config/led/manager.h) \
    $(wildcard include/config/gui.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/display/include/led_manager.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/pwm.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/device.h \
    $(wildcard include/config/kernel/init/priority/default.h) \
    $(wildcard include/config/device/power/management.h) \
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
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/logging/log_core.h \
    $(wildcard include/config/log.h) \
    $(wildcard include/config/log/default/level.h) \
    $(wildcard include/config/flag.h) \
    $(wildcard include/config/foo/log/level.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/logging/util_loops.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/display/include/ugui.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/display/led_display.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include/stdio.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include/bits/restrict.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/include/core/app_manager.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/system/include/input_manager.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/input_dev.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/system/include/sys_manager.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/system/include/esd_manager.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/samples/bt_speaker/src/system_app/system_app.h \
    $(wildcard include/config/tws/ui/event/sync.h) \

src/system_app/system_app_init_input.o: $(deps_src/system_app/system_app_init_input.o)

$(deps_src/system_app/system_app_init_input.o):
