cmd_ext/actions/bluetooth/bt_stack/src/bt_stack/hci_core.o := /opt/csky-elfabiv2/bin/csky-abiv2-elf-gcc -Wp,-MMD,ext/actions/bluetooth/bt_stack/src/bt_stack/.hci_core.o.d  -nostdinc -isystem /opt/csky-elfabiv2/bin/../lib/gcc/csky-elfabiv2/6.3.0/include -isystem /opt/csky-elfabiv2/bin/../lib/gcc/csky-elfabiv2/6.3.0/include-fixed -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/kernel/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/boards/csky/ats2853p2_evb  -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/samples/bt_speaker/outdir/ats2853p2_evb_285l2/include/generated -include /home/sky/Work/2853p2_test/2853p2_bqb/sdk/samples/bt_speaker/outdir/ats2853p2_evb_285l2/include/generated/autoconf.h  -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/lib/crypto/tinycrypt/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/hal/csky/csi/csi_core/include/ -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/fs/fat/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/include/utils -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/include/utils/iterator -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/include/utils/stream -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/include/core -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/utils/cbuf/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/system/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/display/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/media/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/audio -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/ota/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/include/al -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/ -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/usb/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/usb/include/usb/class -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/porting/hal/bluetooth/bt_drv/bt_drv_andesc_phoenix -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/src/inc -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/include -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/src/inc  -I/home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/src/bt_stack -Iext/actions/bluetooth/bt_stack/src/bt_stack -DKERNEL -D__ZEPHYR__=1 -c -g -std=c99 -Wall -Wformat -Wformat-security -D_FORTIFY_SOURCE=2 -Wno-format-zero-length -Wno-main -ffreestanding -Werror -Os -fdiagnostics-color -fno-asynchronous-unwind-tables -fno-pie -fno-pic -fno-stack-protector -ffunction-sections -fdata-sections -mcpu=ck802 -Os -fshort-enums -fsigned-char -fno-common -fno-delete-null-pointer-checks -Wno-unused-but-set-variable -fno-reorder-functions -fno-defer-pop -Wno-pointer-sign -fno-strict-overflow -Werror=implicit-int    -D"KBUILD_STR(s)=\#s" -D"KBUILD_BASENAME=KBUILD_STR(hci_core)"  -D"KBUILD_MODNAME=KBUILD_STR(hci_core)" -c -o ext/actions/bluetooth/bt_stack/src/bt_stack/hci_core.o /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/src/bt_stack/hci_core.c

source_ext/actions/bluetooth/bt_stack/src/bt_stack/hci_core.o := /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/src/bt_stack/hci_core.c

deps_ext/actions/bluetooth/bt_stack/src/bt_stack/hci_core.o := \
    $(wildcard include/config/bt/debug/hci/core.h) \
    $(wildcard include/config/bt/df.h) \
    $(wildcard include/config/bt/hci/acl/flow/control.h) \
    $(wildcard include/config/bt/bredr.h) \
    $(wildcard include/config/bt/property.h) \
    $(wildcard include/config/acts/bt/hci/vs.h) \
    $(wildcard include/config/bt/rpa/timeout.h) \
    $(wildcard include/config/bt/recv/is/rx/thread.h) \
    $(wildcard include/config/bt/rx/stack/size.h) \
    $(wildcard include/config/bt/hci/tx/stack/size.h) \
    $(wildcard include/config/bt/wait/nop.h) \
    $(wildcard include/config/bt/hci/vs/evt/user.h) \
    $(wildcard include/config/bt/ecc.h) \
    $(wildcard include/config/bt/hci/cmd/count.h) \
    $(wildcard include/config/bt/conn.h) \
    $(wildcard include/config/bt/central.h) \
    $(wildcard include/config/bt/whitelist.h) \
    $(wildcard include/config/bt/smp.h) \
    $(wildcard include/config/bt/ext/adv.h) \
    $(wildcard include/config/bt/max/conn.h) \
    $(wildcard include/config/bt/user/phy/update.h) \
    $(wildcard include/config/bt/peripheral.h) \
    $(wildcard include/config/bt/remote/version.h) \
    $(wildcard include/config/bt/auto/phy/update.h) \
    $(wildcard include/config/bt/auto/data/len/update.h) \
    $(wildcard include/config/bt/ext/adv/max/adv/set.h) \
    $(wildcard include/config/bt/user/data/len/update.h) \
    $(wildcard include/config/bt/per/adv/rsp.h) \
    $(wildcard include/config/bt/privacy.h) \
    $(wildcard include/config/bt/per/adv/sync/rsp.h) \
    $(wildcard include/config/bt/remote/info.h) \
    $(wildcard include/config/bt/data/len/update.h) \
    $(wildcard include/config/bt/phy/update.h) \
    $(wildcard include/config/bt/l2cap/rx/mtu.h) \
    $(wildcard include/config/bt/acl/rx/count.h) \
    $(wildcard include/config/bt/id/max.h) \
    $(wildcard include/config/bt/observer.h) \
    $(wildcard include/config/bt/iso/unicast.h) \
    $(wildcard include/config/bt/hci/vs/ext.h) \
    $(wildcard include/config/bt/broadcaster.h) \
    $(wildcard include/config/bt/per/adv/sync.h) \
    $(wildcard include/config/bt/iso/broadcaster.h) \
    $(wildcard include/config/bt/iso/sync/receiver.h) \
    $(wildcard include/config/bt/df/connectionless/cte/rx.h) \
    $(wildcard include/config/bt/df/connection/cte/rx.h) \
    $(wildcard include/config/bt/df/connection/cte/req.h) \
    $(wildcard include/config/net/buf/pool/usage.h) \
    $(wildcard include/config/bt/iso.h) \
    $(wildcard include/config/bt/iso/max/chan.h) \
    $(wildcard include/config/bt/conn/tx/max.h) \
    $(wildcard include/config/bt/iso/tx/buf/count.h) \
    $(wildcard include/config/bt/tinycrypt/ecc.h) \
    $(wildcard include/config/bt/host/crypto.h) \
    $(wildcard include/config/bt/device/name.h) \
    $(wildcard include/config/bt/page/timeout.h) \
    $(wildcard include/config/bt/br/sc/host/supp.h) \
    $(wildcard include/config/bt/debug.h) \
    $(wildcard include/config/bt/hci/vs/ext/detect.h) \
    $(wildcard include/config/bt/hci/tx/prio.h) \
    $(wildcard include/config/bt/rx/prio.h) \
    $(wildcard include/config/bt/device/name/dynamic.h) \
    $(wildcard include/config/bt/device/name/max.h) \
    $(wildcard include/config/bt/l2cap/tx/mtu.h) \
    $(wildcard include/config/bt/ctrl/bqb.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/zephyr.h \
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
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/zephyr/types.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include/stdint.h \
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
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include/stdbool.h \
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
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include/string.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include/bits/restrict.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/lib/libc/minimal/include/stdio.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/misc/byteorder.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/misc/stack.h \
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
    $(wildcard include/config/bootinfo/memory.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/arch/csky/soc/actions/andesc/soc_utils.h \
    $(wildcard include/config/rom/table/entry/addr.h) \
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
    $(wildcard include/config/bt/settings.h) \
    $(wildcard include/config/bt/per/adv/sync/max.h) \
    $(wildcard include/config/bt/scan/with/identity.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_net/buf.h \
    $(wildcard include/config/net/buf/user/data/size.h) \
    $(wildcard include/config/heap/mem/pool/size.h) \
    $(wildcard include/config/net/buf/log.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_stack_os_depend.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/gap.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/addr.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/crypto.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/conn.h \
    $(wildcard include/config/bt/conn/param/update/timeout.h) \
    $(wildcard include/config/bt/create/conn/timeout.h) \
    $(wildcard include/config/bt/smp/sc/only.h) \
    $(wildcard include/config/bt/smp/oob/legacy/pair/only.h) \
    $(wildcard include/config/bt/fixed/passkey.h) \
    $(wildcard include/config/bt/smp/app/pairing/accept.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/hci_err.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/l2cap.h \
    $(wildcard include/config/bt/l2cap/dynamic/channel.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/buf.h \
    $(wildcard include/config/bt/hci/raw.h) \
    $(wildcard include/config/bt/hci/reserve.h) \
    $(wildcard include/config/bt/hci/raw/reserve.h) \
    $(wildcard include/config/bt/rx/buf/len.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/hci.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/hci_vs.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/drivers/bluetooth/hci_driver.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/include/device.h \
    $(wildcard include/config/kernel/init/priority/default.h) \
    $(wildcard include/config/device/power/management.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/hci_acts_vs.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/hfp_hf.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/addr_internal.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/common/log.h \
    $(wildcard include/config/atcs/bt/debug/monitor.h) \
    $(wildcard include/config/atcs/bt/debug/log.h) \
    $(wildcard include/config/bt/assert/verbose.h) \
    $(wildcard include/config/bt/assert/panic.h) \
    $(wildcard include/config/bt/assert.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/samples/bt_speaker/outdir/ats2853p2_evb_285l2/include/generated/offsets.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/uuid.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/uuid_non_std.h \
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
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/common/rpa.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/src/inc/keys.h \
    $(wildcard include/config/bt/signing.h) \
    $(wildcard include/config/bt/smp/sc/pair/only.h) \
    $(wildcard include/config/bt/keys/overwrite/oldest.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/src/inc/monitor.h \
    $(wildcard include/config/bt/debug/monitor.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/src/inc/hci_core.h \
    $(wildcard include/config/bt/ext/adv/legacy/support.h) \
    $(wildcard include/config/bt/per/adv/sync/buf/size.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/src/inc/hci_ecc.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/src/inc/ecc.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/src/bt_stack/id.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/src/bt_stack/adv.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/src/bt_stack/scan.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/src/inc/conn_internal.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/include/acts_bluetooth/iso.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/src/bt_stack/iso_internal.h \
    $(wildcard include/config/bt/debug/iso.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/src/inc/l2cap_internal.h \
    $(wildcard include/config/bt/debug/l2cap.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/src/inc/gatt_internal.h \
    $(wildcard include/config/bt/gatt/client.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/src/inc/smp.h \
    $(wildcard include/config/bt/smp/min/enc/key/size.h) \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/src/inc/crypto.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/src/inc/property.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/base/include/core/property_manager.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/src/inc/common_internal.h \
  /home/sky/Work/2853p2_test/2853p2_bqb/sdk/ext/actions/bluetooth/bt_stack/src/inc/keys_br_store.h \

ext/actions/bluetooth/bt_stack/src/bt_stack/hci_core.o: $(deps_ext/actions/bluetooth/bt_stack/src/bt_stack/hci_core.o)

$(deps_ext/actions/bluetooth/bt_stack/src/bt_stack/hci_core.o):
