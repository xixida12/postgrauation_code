cmd_/home/lzg/DAS_code/top/DAS/driver/axidma_chrdev.o := /home/lzg/fmsh/FMQL/FMQL-Linux-SDK-Prj-20230801/gcc-linaro-7.3.1-2018.05-x86_64_arm-linux-gnueabihf/bin/arm-linux-gnueabihf-gcc -Wp,-MD,/home/lzg/DAS_code/top/DAS/driver/.axidma_chrdev.o.d  -nostdinc -isystem /home/lzg/fmsh/FMQL/FMQL-Linux-SDK-Prj-20230801/gcc-linaro-7.3.1-2018.05-x86_64_arm-linux-gnueabihf/bin/../lib/gcc/arm-linux-gnueabihf/7.3.1/include -I/opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include -I./arch/arm/include/generated  -I/opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include -I./include -I/opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/uapi -I./arch/arm/include/generated/uapi -I/opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi -I./include/generated/uapi -include /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/kconfig.h  -I/home/lzg/DAS_code/top/DAS/driver -I/home/lzg/DAS_code/top/DAS/driver -D__KERNEL__ -mlittle-endian -Wall -Wundef -Wstrict-prototypes -Wno-trigraphs -fno-strict-aliasing -fno-common -fshort-wchar -Werror-implicit-function-declaration -Wno-format-security -std=gnu89 -fno-PIE -fno-dwarf2-cfi-asm -fno-ipa-sra -mabi=aapcs-linux -mno-thumb-interwork -mfpu=vfp -funwind-tables -marm -D__LINUX_ARM_ARCH__=7 -march=armv7-a -msoft-float -Uarm -fno-delete-null-pointer-checks -Wno-frame-address -Wno-format-truncation -Wno-format-overflow -Wno-int-in-bool-context -Os -Wno-maybe-uninitialized --param=allow-store-data-races=0 -DCC_HAVE_ASM_GOTO -Wframe-larger-than=1024 -fno-stack-protector -Wno-unused-but-set-variable -Wno-unused-const-variable -fomit-frame-pointer -fno-var-tracking-assignments -Wdeclaration-after-statement -Wno-pointer-sign -fno-strict-overflow -fconserve-stack -Werror=implicit-int -Werror=strict-prototypes -Werror=date-time -Werror=incompatible-pointer-types -Werror=designated-init  /home/lzg/DAS_code/top/DAS/include -Werror -ggdb  -DMODULE  -DKBUILD_BASENAME='"axidma_chrdev"'  -DKBUILD_MODNAME='"axidma"' -c -o /home/lzg/DAS_code/top/DAS/driver/.tmp_axidma_chrdev.o /home/lzg/DAS_code/top/DAS/driver/axidma_chrdev.c

source_/home/lzg/DAS_code/top/DAS/driver/axidma_chrdev.o := /home/lzg/DAS_code/top/DAS/driver/axidma_chrdev.c

deps_/home/lzg/DAS_code/top/DAS/driver/axidma_chrdev.o := \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/list.h \
    $(wildcard include/config/debug/list.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/types.h \
    $(wildcard include/config/have/uid16.h) \
    $(wildcard include/config/uid16.h) \
    $(wildcard include/config/lbdaf.h) \
    $(wildcard include/config/arch/dma/addr/t/64bit.h) \
    $(wildcard include/config/phys/addr/t/64bit.h) \
    $(wildcard include/config/64bit.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/types.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/uapi/asm/types.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/int-ll64.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/asm-generic/int-ll64.h \
  arch/arm/include/generated/uapi/asm/bitsperlong.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/bitsperlong.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/asm-generic/bitsperlong.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/posix_types.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/stddef.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/stddef.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/compiler.h \
    $(wildcard include/config/trace/branch/profiling.h) \
    $(wildcard include/config/profile/all/branches.h) \
    $(wildcard include/config/stack/validation.h) \
    $(wildcard include/config/kasan.h) \
    $(wildcard include/config/enable/must/check.h) \
    $(wildcard include/config/enable/warn/deprecated.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/compiler-gcc.h \
    $(wildcard include/config/arch/supports/optimized/inlining.h) \
    $(wildcard include/config/optimize/inlining.h) \
    $(wildcard include/config/gcov/kernel.h) \
    $(wildcard include/config/arch/use/builtin/bswap.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/uapi/asm/posix_types.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/asm-generic/posix_types.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/poison.h \
    $(wildcard include/config/illegal/pointer/value.h) \
    $(wildcard include/config/page/poisoning/zero.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/const.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/kernel.h \
    $(wildcard include/config/preempt/voluntary.h) \
    $(wildcard include/config/debug/atomic/sleep.h) \
    $(wildcard include/config/mmu.h) \
    $(wildcard include/config/prove/locking.h) \
    $(wildcard include/config/arch/has/refcount.h) \
    $(wildcard include/config/panic/timeout.h) \
    $(wildcard include/config/tracing.h) \
    $(wildcard include/config/ftrace/mcount/record.h) \
  /home/lzg/fmsh/FMQL/FMQL-Linux-SDK-Prj-20230801/gcc-linaro-7.3.1-2018.05-x86_64_arm-linux-gnueabihf/lib/gcc/arm-linux-gnueabihf/7.3.1/include/stdarg.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/linkage.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/stringify.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/export.h \
    $(wildcard include/config/have/underscore/symbol/prefix.h) \
    $(wildcard include/config/modules.h) \
    $(wildcard include/config/modversions.h) \
    $(wildcard include/config/module/rel/crcs.h) \
    $(wildcard include/config/trim/unused/ksyms.h) \
    $(wildcard include/config/unused/symbols.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/linkage.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/bitops.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/bitops.h \
    $(wildcard include/config/smp.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/irqflags.h \
    $(wildcard include/config/trace/irqflags.h) \
    $(wildcard include/config/preempt/rt/full.h) \
    $(wildcard include/config/irqsoff/tracer.h) \
    $(wildcard include/config/preempt/tracer.h) \
    $(wildcard include/config/trace/irqflags/support.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/typecheck.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/irqflags.h \
    $(wildcard include/config/cpu/v7m.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/ptrace.h \
    $(wildcard include/config/arm/thumb.h) \
    $(wildcard include/config/thumb2/kernel.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/uapi/asm/ptrace.h \
    $(wildcard include/config/cpu/endian/be8.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/hwcap.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/uapi/asm/hwcap.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/irqflags.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/barrier.h \
    $(wildcard include/config/cpu/32v6k.h) \
    $(wildcard include/config/cpu/xsc3.h) \
    $(wildcard include/config/cpu/fa526.h) \
    $(wildcard include/config/arm/heavy/mb.h) \
    $(wildcard include/config/arm/dma/mem/bufferable.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/barrier.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/bitops/non-atomic.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/bitops/fls64.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/bitops/sched.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/bitops/hweight.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/bitops/arch_hweight.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/bitops/const_hweight.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/bitops/lock.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/bitops/le.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/uapi/asm/byteorder.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/byteorder/little_endian.h \
    $(wildcard include/config/cpu/big/endian.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/byteorder/little_endian.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/swab.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/swab.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/swab.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/uapi/asm/swab.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/byteorder/generic.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/bitops/ext2-atomic-setbit.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/log2.h \
    $(wildcard include/config/arch/has/ilog2/u32.h) \
    $(wildcard include/config/arch/has/ilog2/u64.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/printk.h \
    $(wildcard include/config/message/loglevel/default.h) \
    $(wildcard include/config/console/loglevel/default.h) \
    $(wildcard include/config/early/printk.h) \
    $(wildcard include/config/printk/nmi.h) \
    $(wildcard include/config/printk.h) \
    $(wildcard include/config/dynamic/debug.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/init.h \
    $(wildcard include/config/strict/kernel/rwx.h) \
    $(wildcard include/config/strict/module/rwx.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/kern_levels.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/cache.h \
    $(wildcard include/config/arch/has/cache/line/size.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/kernel.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/sysinfo.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/cache.h \
    $(wildcard include/config/arm/l1/cache/shift.h) \
    $(wildcard include/config/aeabi.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/build_bug.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/div64.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/compiler.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/div64.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/sched.h \
    $(wildcard include/config/virt/cpu/accounting/native.h) \
    $(wildcard include/config/sched/info.h) \
    $(wildcard include/config/schedstats.h) \
    $(wildcard include/config/fair/group/sched.h) \
    $(wildcard include/config/rt/group/sched.h) \
    $(wildcard include/config/thread/info/in/task.h) \
    $(wildcard include/config/cgroup/sched.h) \
    $(wildcard include/config/preempt/notifiers.h) \
    $(wildcard include/config/blk/dev/io/trace.h) \
    $(wildcard include/config/preempt/count.h) \
    $(wildcard include/config/sched/debug.h) \
    $(wildcard include/config/preempt/rcu.h) \
    $(wildcard include/config/tasks/rcu.h) \
    $(wildcard include/config/memcg.h) \
    $(wildcard include/config/slob.h) \
    $(wildcard include/config/compat/brk.h) \
    $(wildcard include/config/cgroups.h) \
    $(wildcard include/config/cc/stackprotector.h) \
    $(wildcard include/config/arch/has/scaled/cputime.h) \
    $(wildcard include/config/virt/cpu/accounting/gen.h) \
    $(wildcard include/config/no/hz/full.h) \
    $(wildcard include/config/posix/timers.h) \
    $(wildcard include/config/preempt/rt/base.h) \
    $(wildcard include/config/sysvipc.h) \
    $(wildcard include/config/detect/hung/task.h) \
    $(wildcard include/config/auditsyscall.h) \
    $(wildcard include/config/rt/mutexes.h) \
    $(wildcard include/config/debug/mutexes.h) \
    $(wildcard include/config/lockdep.h) \
    $(wildcard include/config/lockdep/crossrelease.h) \
    $(wildcard include/config/ubsan.h) \
    $(wildcard include/config/block.h) \
    $(wildcard include/config/task/xacct.h) \
    $(wildcard include/config/cpusets.h) \
    $(wildcard include/config/intel/rdt.h) \
    $(wildcard include/config/futex.h) \
    $(wildcard include/config/compat.h) \
    $(wildcard include/config/perf/events.h) \
    $(wildcard include/config/debug/preempt.h) \
    $(wildcard include/config/numa.h) \
    $(wildcard include/config/numa/balancing.h) \
    $(wildcard include/config/task/delay/acct.h) \
    $(wildcard include/config/fault/injection.h) \
    $(wildcard include/config/latencytop.h) \
    $(wildcard include/config/function/graph/tracer.h) \
    $(wildcard include/config/kcov.h) \
    $(wildcard include/config/uprobes.h) \
    $(wildcard include/config/bcache.h) \
    $(wildcard include/config/highmem.h) \
    $(wildcard include/config/x86/32.h) \
    $(wildcard include/config/vmap/stack.h) \
    $(wildcard include/config/livepatch.h) \
    $(wildcard include/config/security.h) \
    $(wildcard include/config/preempt/lazy.h) \
    $(wildcard include/config/preempt.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/sched.h \
  arch/arm/include/generated/asm/current.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/current.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/thread_info.h \
    $(wildcard include/config/debug/stack/usage.h) \
    $(wildcard include/config/debug/kmemleak.h) \
    $(wildcard include/config/have/arch/within/stack/frames.h) \
    $(wildcard include/config/hardened/usercopy.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/bug.h \
    $(wildcard include/config/generic/bug.h) \
    $(wildcard include/config/bug/on/data/corruption.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/bug.h \
    $(wildcard include/config/debug/bugverbose.h) \
    $(wildcard include/config/arm/lpae.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/opcodes.h \
    $(wildcard include/config/cpu/endian/be32.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/bug.h \
    $(wildcard include/config/bug.h) \
    $(wildcard include/config/generic/bug/relative/pointers.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/restart_block.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/thread_info.h \
    $(wildcard include/config/crunch.h) \
    $(wildcard include/config/arm/thumbee.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/fpstate.h \
    $(wildcard include/config/vfpv3.h) \
    $(wildcard include/config/iwmmxt.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/page.h \
    $(wildcard include/config/cpu/copy/v4wt.h) \
    $(wildcard include/config/cpu/copy/v4wb.h) \
    $(wildcard include/config/cpu/copy/feroceon.h) \
    $(wildcard include/config/cpu/copy/fa.h) \
    $(wildcard include/config/cpu/sa1100.h) \
    $(wildcard include/config/cpu/xscale.h) \
    $(wildcard include/config/cpu/copy/v6.h) \
    $(wildcard include/config/kuser/helpers.h) \
    $(wildcard include/config/have/arch/pfn/valid.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/glue.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/pgtable-2level-types.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/memory.h \
    $(wildcard include/config/need/mach/memory/h.h) \
    $(wildcard include/config/page/offset.h) \
    $(wildcard include/config/dram/base.h) \
    $(wildcard include/config/dram/size.h) \
    $(wildcard include/config/xip/kernel.h) \
    $(wildcard include/config/have/tcm.h) \
    $(wildcard include/config/arm/patch/phys/virt.h) \
    $(wildcard include/config/phys/offset.h) \
    $(wildcard include/config/xip/phys/addr.h) \
    $(wildcard include/config/debug/virtual.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/sizes.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/memory_model.h \
    $(wildcard include/config/flatmem.h) \
    $(wildcard include/config/discontigmem.h) \
    $(wildcard include/config/sparsemem/vmemmap.h) \
    $(wildcard include/config/sparsemem.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/pfn.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/getorder.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/pid.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/rculist.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/rcupdate.h \
    $(wildcard include/config/rcu/stall/common.h) \
    $(wildcard include/config/rcu/nocb/cpu.h) \
    $(wildcard include/config/tree/rcu.h) \
    $(wildcard include/config/tiny/rcu.h) \
    $(wildcard include/config/debug/objects/rcu/head.h) \
    $(wildcard include/config/hotplug/cpu.h) \
    $(wildcard include/config/prove/rcu.h) \
    $(wildcard include/config/debug/lock/alloc.h) \
    $(wildcard include/config/rcu/boost.h) \
    $(wildcard include/config/arch/weak/release/acquire.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/atomic.h \
    $(wildcard include/config/generic/atomic64.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/atomic.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/prefetch.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/processor.h \
    $(wildcard include/config/have/hw/breakpoint.h) \
    $(wildcard include/config/arm/errata/754327.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/hw_breakpoint.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/unified.h \
    $(wildcard include/config/arm/asm/unified.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/cmpxchg.h \
    $(wildcard include/config/cpu/sa110.h) \
    $(wildcard include/config/cpu/v6.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/cmpxchg-local.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/atomic-long.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/preempt.h \
  arch/arm/include/generated/asm/preempt.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/preempt.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/bottom_half.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/lockdep.h \
    $(wildcard include/config/lock/stat.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/cpumask.h \
    $(wildcard include/config/cpumask/offstack.h) \
    $(wildcard include/config/debug/per/cpu/maps.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/threads.h \
    $(wildcard include/config/nr/cpus.h) \
    $(wildcard include/config/base/small.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/bitmap.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/string.h \
    $(wildcard include/config/binary/printf.h) \
    $(wildcard include/config/fortify/source.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/string.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/string.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/rcu_assign_pointer.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/rcutree.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/sem.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/time64.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/time.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/math64.h \
    $(wildcard include/config/arch/supports/int128.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/sem.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/ipc.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/spinlock.h \
    $(wildcard include/config/debug/spinlock.h) \
    $(wildcard include/config/generic/lockbreak.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/spinlock_types.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/spinlock_types_raw.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/spinlock_types.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/spinlock_types_nort.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/rwlock_types.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/spinlock.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/rwlock.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/spinlock_api_smp.h \
    $(wildcard include/config/inline/spin/lock.h) \
    $(wildcard include/config/inline/spin/lock/bh.h) \
    $(wildcard include/config/inline/spin/lock/irq.h) \
    $(wildcard include/config/inline/spin/lock/irqsave.h) \
    $(wildcard include/config/inline/spin/trylock.h) \
    $(wildcard include/config/inline/spin/trylock/bh.h) \
    $(wildcard include/config/uninline/spin/unlock.h) \
    $(wildcard include/config/inline/spin/unlock/bh.h) \
    $(wildcard include/config/inline/spin/unlock/irq.h) \
    $(wildcard include/config/inline/spin/unlock/irqrestore.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/rwlock_api_smp.h \
    $(wildcard include/config/inline/read/lock.h) \
    $(wildcard include/config/inline/write/lock.h) \
    $(wildcard include/config/inline/read/lock/bh.h) \
    $(wildcard include/config/inline/write/lock/bh.h) \
    $(wildcard include/config/inline/read/lock/irq.h) \
    $(wildcard include/config/inline/write/lock/irq.h) \
    $(wildcard include/config/inline/read/lock/irqsave.h) \
    $(wildcard include/config/inline/write/lock/irqsave.h) \
    $(wildcard include/config/inline/read/trylock.h) \
    $(wildcard include/config/inline/write/trylock.h) \
    $(wildcard include/config/inline/read/unlock.h) \
    $(wildcard include/config/inline/write/unlock.h) \
    $(wildcard include/config/inline/read/unlock/bh.h) \
    $(wildcard include/config/inline/write/unlock/bh.h) \
    $(wildcard include/config/inline/read/unlock/irq.h) \
    $(wildcard include/config/inline/write/unlock/irq.h) \
    $(wildcard include/config/inline/read/unlock/irqrestore.h) \
    $(wildcard include/config/inline/write/unlock/irqrestore.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/uidgid.h \
    $(wildcard include/config/multiuser.h) \
    $(wildcard include/config/user/ns.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/highuid.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/rhashtable.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/err.h \
  arch/arm/include/generated/uapi/asm/errno.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/asm-generic/errno.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/asm-generic/errno-base.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/errno.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/errno.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/jhash.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/unaligned/packed_struct.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/list_nulls.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/workqueue.h \
    $(wildcard include/config/debug/objects/work.h) \
    $(wildcard include/config/freezer.h) \
    $(wildcard include/config/sysfs.h) \
    $(wildcard include/config/wq/watchdog.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/timer.h \
    $(wildcard include/config/debug/objects/timers.h) \
    $(wildcard include/config/no/hz/common.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/ktime.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/time.h \
    $(wildcard include/config/arch/uses/gettimeoffset.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/seqlock.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/jiffies.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/timex.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/timex.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/param.h \
  arch/arm/include/generated/uapi/asm/param.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/param.h \
    $(wildcard include/config/hz.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/asm-generic/param.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/timex.h \
  include/generated/timeconst.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/timekeeping.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/debugobjects.h \
    $(wildcard include/config/debug/objects.h) \
    $(wildcard include/config/debug/objects/free.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/mutex.h \
    $(wildcard include/config/mutex/spin/on/owner.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/osq_lock.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/debug_locks.h \
    $(wildcard include/config/debug/locking/api/selftests.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/ipc.h \
  arch/arm/include/generated/uapi/asm/ipcbuf.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/asm-generic/ipcbuf.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/refcount.h \
    $(wildcard include/config/refcount/full.h) \
  arch/arm/include/generated/uapi/asm/sembuf.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/asm-generic/sembuf.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/shm.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/shm.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/asm-generic/hugetlb_encode.h \
  arch/arm/include/generated/uapi/asm/shmbuf.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/asm-generic/shmbuf.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/shmparam.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/kcov.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/kcov.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/plist.h \
    $(wildcard include/config/debug/pi/list.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/hrtimer.h \
    $(wildcard include/config/high/res/timers.h) \
    $(wildcard include/config/time/low/res.h) \
    $(wildcard include/config/timerfd.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/rbtree.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/percpu.h \
    $(wildcard include/config/need/per/cpu/embed/first/chunk.h) \
    $(wildcard include/config/need/per/cpu/page/first/chunk.h) \
    $(wildcard include/config/have/setup/per/cpu/area.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/mmdebug.h \
    $(wildcard include/config/debug/vm.h) \
    $(wildcard include/config/debug/vm/pgflags.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/smp.h \
    $(wildcard include/config/up/late/init.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/llist.h \
    $(wildcard include/config/arch/have/nmi/safe/cmpxchg.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/smp.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/percpu.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/percpu.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/percpu-defs.h \
    $(wildcard include/config/debug/force/weak/per/cpu.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/timerqueue.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/wait.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/wait.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/seccomp.h \
    $(wildcard include/config/seccomp.h) \
    $(wildcard include/config/have/arch/seccomp/filter.h) \
    $(wildcard include/config/seccomp/filter.h) \
    $(wildcard include/config/checkpoint/restore.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/seccomp.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/nodemask.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/numa.h \
    $(wildcard include/config/nodes/shift.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/resource.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/resource.h \
  arch/arm/include/generated/uapi/asm/resource.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/resource.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/asm-generic/resource.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/latencytop.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/sched/prio.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/signal_types.h \
    $(wildcard include/config/old/sigaction.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/signal.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/signal.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/uapi/asm/signal.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/asm-generic/signal-defs.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/uapi/asm/sigcontext.h \
  arch/arm/include/generated/uapi/asm/siginfo.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/asm-generic/siginfo.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/mm_types_task.h \
    $(wildcard include/config/arch/want/batched/unmap/tlb/flush.h) \
    $(wildcard include/config/split/ptlock/cpus.h) \
    $(wildcard include/config/arch/enable/split/pmd/ptlock.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/task_io_accounting.h \
    $(wildcard include/config/task/io/accounting.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/kmap_types.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/device.h \
    $(wildcard include/config/debug/devres.h) \
    $(wildcard include/config/srcu.h) \
    $(wildcard include/config/generic/msi/irq/domain.h) \
    $(wildcard include/config/pinctrl.h) \
    $(wildcard include/config/generic/msi/irq.h) \
    $(wildcard include/config/dma/cma.h) \
    $(wildcard include/config/pm/sleep.h) \
    $(wildcard include/config/of.h) \
    $(wildcard include/config/devtmpfs.h) \
    $(wildcard include/config/sysfs/deprecated.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/ioport.h \
    $(wildcard include/config/memory/hotremove.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/kobject.h \
    $(wildcard include/config/uevent/helper.h) \
    $(wildcard include/config/debug/kobject/release.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/sysfs.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/kernfs.h \
    $(wildcard include/config/kernfs.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/idr.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/radix-tree.h \
    $(wildcard include/config/radix/tree/multiorder.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/gfp.h \
    $(wildcard include/config/zone/dma.h) \
    $(wildcard include/config/zone/dma32.h) \
    $(wildcard include/config/zone/device.h) \
    $(wildcard include/config/memory/isolation.h) \
    $(wildcard include/config/compaction.h) \
    $(wildcard include/config/cma.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/mmzone.h \
    $(wildcard include/config/force/max/zoneorder.h) \
    $(wildcard include/config/zsmalloc.h) \
    $(wildcard include/config/memory/hotplug.h) \
    $(wildcard include/config/flat/node/mem/map.h) \
    $(wildcard include/config/page/extension.h) \
    $(wildcard include/config/no/bootmem.h) \
    $(wildcard include/config/deferred/struct/page/init.h) \
    $(wildcard include/config/transparent/hugepage.h) \
    $(wildcard include/config/have/memory/present.h) \
    $(wildcard include/config/have/memoryless/nodes.h) \
    $(wildcard include/config/need/node/memmap/size.h) \
    $(wildcard include/config/have/memblock/node/map.h) \
    $(wildcard include/config/need/multiple/nodes.h) \
    $(wildcard include/config/have/arch/early/pfn/to/nid.h) \
    $(wildcard include/config/sparsemem/extreme.h) \
    $(wildcard include/config/holes/in/zone.h) \
    $(wildcard include/config/arch/has/holes/memorymodel.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/pageblock-flags.h \
    $(wildcard include/config/hugetlb/page.h) \
    $(wildcard include/config/hugetlb/page/size/variable.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/page-flags-layout.h \
  include/generated/bounds.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/memory_hotplug.h \
    $(wildcard include/config/arch/has/add/pages.h) \
    $(wildcard include/config/have/arch/nodedata/extension.h) \
    $(wildcard include/config/have/bootmem/info/node.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/notifier.h \
    $(wildcard include/config/tree/srcu.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/rwsem.h \
    $(wildcard include/config/rwsem/spin/on/owner.h) \
    $(wildcard include/config/rwsem/generic/spinlock.h) \
  arch/arm/include/generated/asm/rwsem.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/rwsem.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/srcu.h \
    $(wildcard include/config/tiny/srcu.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/rcu_segcblist.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/srcutree.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/rcu_node_tree.h \
    $(wildcard include/config/rcu/fanout.h) \
    $(wildcard include/config/rcu/fanout/leaf.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/completion.h \
    $(wildcard include/config/lockdep/completions.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/swait.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/topology.h \
    $(wildcard include/config/use/percpu/numa/node/id.h) \
    $(wildcard include/config/sched/smt.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/topology.h \
    $(wildcard include/config/arm/cpu/topology.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/topology.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/kobject_ns.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/stat.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/uapi/asm/stat.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/stat.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/kref.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/klist.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/pinctrl/devinfo.h \
    $(wildcard include/config/pm.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/pinctrl/consumer.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/seq_file.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/fs.h \
    $(wildcard include/config/fs/posix/acl.h) \
    $(wildcard include/config/cgroup/writeback.h) \
    $(wildcard include/config/ima.h) \
    $(wildcard include/config/fsnotify.h) \
    $(wildcard include/config/fs/encryption.h) \
    $(wildcard include/config/epoll.h) \
    $(wildcard include/config/file/locking.h) \
    $(wildcard include/config/quota.h) \
    $(wildcard include/config/fs/dax.h) \
    $(wildcard include/config/mandatory/file/locking.h) \
    $(wildcard include/config/migration.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/wait_bit.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/kdev_t.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/kdev_t.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/dcache.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/rculist_bl.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/list_bl.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/bit_spinlock.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/lockref.h \
    $(wildcard include/config/arch/use/cmpxchg/lockref.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/stringhash.h \
    $(wildcard include/config/dcache/word/access.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/hash.h \
    $(wildcard include/config/have/arch/hash.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/path.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/list_lru.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/shrinker.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/mm_types.h \
    $(wildcard include/config/have/cmpxchg/double.h) \
    $(wildcard include/config/have/aligned/struct/page.h) \
    $(wildcard include/config/kmemcheck.h) \
    $(wildcard include/config/userfaultfd.h) \
    $(wildcard include/config/have/arch/compat/mmap/bases.h) \
    $(wildcard include/config/pgtable/levels.h) \
    $(wildcard include/config/membarrier.h) \
    $(wildcard include/config/aio.h) \
    $(wildcard include/config/mmu/notifier.h) \
    $(wildcard include/config/hmm.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/auxvec.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/auxvec.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/auxvec.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/uapi/asm/auxvec.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/uprobes.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/mmu.h \
    $(wildcard include/config/cpu/has/asid.h) \
    $(wildcard include/config/vdso.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/capability.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/capability.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/semaphore.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/fcntl.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/fcntl.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/uapi/asm/fcntl.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/asm-generic/fcntl.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/fiemap.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/migrate_mode.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/percpu-rwsem.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/rcuwait.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/rcu_sync.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/delayed_call.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/uuid.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/uuid.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/errseq.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/fs.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/limits.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/ioctl.h \
  arch/arm/include/generated/uapi/asm/ioctl.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/ioctl.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/asm-generic/ioctl.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/quota.h \
    $(wildcard include/config/quota/netlink/interface.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/percpu_counter.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/dqblk_xfs.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/dqblk_v1.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/dqblk_v2.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/dqblk_qtree.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/projid.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/quota.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/nfs_fs_i.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/cred.h \
    $(wildcard include/config/debug/credentials.h) \
    $(wildcard include/config/keys.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/key.h \
    $(wildcard include/config/sysctl.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/sysctl.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/sysctl.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/assoc_array.h \
    $(wildcard include/config/associative/array.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/selinux.h \
    $(wildcard include/config/security/selinux.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/sched/user.h \
    $(wildcard include/config/fanotify.h) \
    $(wildcard include/config/posix/mqueue.h) \
    $(wildcard include/config/bpf/syscall.h) \
    $(wildcard include/config/net.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/pinctrl/pinctrl-state.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/pm.h \
    $(wildcard include/config/vt/console/sleep.h) \
    $(wildcard include/config/pm/clk.h) \
    $(wildcard include/config/pm/generic/domains.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/ratelimit.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/device.h \
    $(wildcard include/config/dmabounce.h) \
    $(wildcard include/config/iommu/api.h) \
    $(wildcard include/config/arm/dma/use/iommu.h) \
    $(wildcard include/config/xen.h) \
    $(wildcard include/config/arch/omap.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/pm_wakeup.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/cdev.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/mm.h \
    $(wildcard include/config/have/arch/mmap/rnd/bits.h) \
    $(wildcard include/config/have/arch/mmap/rnd/compat/bits.h) \
    $(wildcard include/config/mem/soft/dirty.h) \
    $(wildcard include/config/arch/uses/high/vma/flags.h) \
    $(wildcard include/config/x86.h) \
    $(wildcard include/config/x86/intel/memory/protection/keys.h) \
    $(wildcard include/config/ppc.h) \
    $(wildcard include/config/parisc.h) \
    $(wildcard include/config/metag.h) \
    $(wildcard include/config/ia64.h) \
    $(wildcard include/config/x86/intel/mpx.h) \
    $(wildcard include/config/stack/growsup.h) \
    $(wildcard include/config/device/private.h) \
    $(wildcard include/config/device/public.h) \
    $(wildcard include/config/shmem.h) \
    $(wildcard include/config/debug/vm/rb.h) \
    $(wildcard include/config/page/poisoning.h) \
    $(wildcard include/config/debug/pagealloc.h) \
    $(wildcard include/config/hibernation.h) \
    $(wildcard include/config/hugetlbfs.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/range.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/percpu-refcount.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/page_ext.h \
    $(wildcard include/config/idle/page/tracking.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/stacktrace.h \
    $(wildcard include/config/stacktrace.h) \
    $(wildcard include/config/user/stacktrace/support.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/stackdepot.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/page_ref.h \
    $(wildcard include/config/debug/page/ref.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/page-flags.h \
    $(wildcard include/config/arch/uses/pg/uncached.h) \
    $(wildcard include/config/memory/failure.h) \
    $(wildcard include/config/swap.h) \
    $(wildcard include/config/thp/swap.h) \
    $(wildcard include/config/ksm.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/tracepoint-defs.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/static_key.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/jump_label.h \
    $(wildcard include/config/jump/label.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/memremap.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/pgtable.h \
    $(wildcard include/config/highpte.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/proc-fns.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/glue-proc.h \
    $(wildcard include/config/cpu/arm7tdmi.h) \
    $(wildcard include/config/cpu/arm720t.h) \
    $(wildcard include/config/cpu/arm740t.h) \
    $(wildcard include/config/cpu/arm9tdmi.h) \
    $(wildcard include/config/cpu/arm920t.h) \
    $(wildcard include/config/cpu/arm922t.h) \
    $(wildcard include/config/cpu/arm925t.h) \
    $(wildcard include/config/cpu/arm926t.h) \
    $(wildcard include/config/cpu/arm940t.h) \
    $(wildcard include/config/cpu/arm946e.h) \
    $(wildcard include/config/cpu/arm1020.h) \
    $(wildcard include/config/cpu/arm1020e.h) \
    $(wildcard include/config/cpu/arm1022.h) \
    $(wildcard include/config/cpu/arm1026.h) \
    $(wildcard include/config/cpu/mohawk.h) \
    $(wildcard include/config/cpu/feroceon.h) \
    $(wildcard include/config/cpu/v6k.h) \
    $(wildcard include/config/cpu/pj4b.h) \
    $(wildcard include/config/cpu/v7.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/pgtable-nopud.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/pgtable-nop4d-hack.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/5level-fixup.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/pgtable-hwdef.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/pgtable-2level-hwdef.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/tlbflush.h \
    $(wildcard include/config/smp/on/up.h) \
    $(wildcard include/config/cpu/tlb/v4wt.h) \
    $(wildcard include/config/cpu/tlb/fa.h) \
    $(wildcard include/config/cpu/tlb/v4wbi.h) \
    $(wildcard include/config/cpu/tlb/feroceon.h) \
    $(wildcard include/config/cpu/tlb/v4wb.h) \
    $(wildcard include/config/cpu/tlb/v6.h) \
    $(wildcard include/config/cpu/tlb/v7.h) \
    $(wildcard include/config/arm/errata/720789.h) \
    $(wildcard include/config/arm/errata/798181.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/pgtable-2level.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/pgtable.h \
    $(wildcard include/config/have/arch/transparent/hugepage/pud.h) \
    $(wildcard include/config/have/arch/soft/dirty.h) \
    $(wildcard include/config/arch/enable/thp/migration.h) \
    $(wildcard include/config/have/arch/huge/vmap.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/huge_mm.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/sched/coredump.h \
    $(wildcard include/config/core/dump/default/elf/headers.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/vmstat.h \
    $(wildcard include/config/vm/event/counters.h) \
    $(wildcard include/config/debug/tlbflush.h) \
    $(wildcard include/config/debug/vm/vmacache.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/vm_event_item.h \
    $(wildcard include/config/memory/balloon.h) \
    $(wildcard include/config/balloon/compaction.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/uaccess.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/kasan-checks.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/uaccess.h \
    $(wildcard include/config/cpu/sw/domain/pan.h) \
    $(wildcard include/config/cpu/use/domains.h) \
    $(wildcard include/config/uaccess/with/memcpy.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/domain.h \
    $(wildcard include/config/io/36.h) \
    $(wildcard include/config/cpu/cp15/mmu.h) \
  arch/arm/include/generated/asm/extable.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/extable.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/slab.h \
    $(wildcard include/config/debug/slab.h) \
    $(wildcard include/config/failslab.h) \
    $(wildcard include/config/have/hardened/usercopy/allocator.h) \
    $(wildcard include/config/slab.h) \
    $(wildcard include/config/slub.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/kmemleak.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/vmalloc.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/kasan.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/of_device.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/cpu.h \
    $(wildcard include/config/pm/sleep/smp.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/node.h \
    $(wildcard include/config/memory/hotplug/sparse.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/cpuhotplug.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/platform_device.h \
    $(wildcard include/config/suspend.h) \
    $(wildcard include/config/hibernate/callbacks.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/mod_devicetable.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/of_platform.h \
    $(wildcard include/config/of/address.h) \
    $(wildcard include/config/of/dynamic.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/of.h \
    $(wildcard include/config/sparc.h) \
    $(wildcard include/config/attach/node.h) \
    $(wildcard include/config/detach/node.h) \
    $(wildcard include/config/add/property.h) \
    $(wildcard include/config/remove/property.h) \
    $(wildcard include/config/update/property.h) \
    $(wildcard include/config/of/numa.h) \
    $(wildcard include/config/no/change.h) \
    $(wildcard include/config/change/add.h) \
    $(wildcard include/config/change/remove.h) \
    $(wildcard include/config/of/resolve.h) \
    $(wildcard include/config/of/overlay.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/property.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/fwnode.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/dma-buf.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/file.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/scatterlist.h \
    $(wildcard include/config/debug/sg.h) \
    $(wildcard include/config/need/sg/dma/length.h) \
    $(wildcard include/config/arch/has/sg/chain.h) \
    $(wildcard include/config/sg/pool.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/io.h \
    $(wildcard include/config/pci.h) \
    $(wildcard include/config/need/mach/io/h.h) \
    $(wildcard include/config/pcmcia/soc/common.h) \
    $(wildcard include/config/isa.h) \
    $(wildcard include/config/pccard.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/pci_iomap.h \
    $(wildcard include/config/no/generic/pci/ioport/map.h) \
    $(wildcard include/config/generic/pci/iomap.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/xen/xen.h \
    $(wildcard include/config/xen/pvh.h) \
    $(wildcard include/config/xen/dom0.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/io.h \
    $(wildcard include/config/generic/iomap.h) \
    $(wildcard include/config/has/ioport/map.h) \
    $(wildcard include/config/virt/to/bus.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/dma-mapping.h \
    $(wildcard include/config/have/generic/dma/coherent.h) \
    $(wildcard include/config/has/dma.h) \
    $(wildcard include/config/arch/has/dma/set/coherent/mask.h) \
    $(wildcard include/config/need/dma/map/state.h) \
    $(wildcard include/config/dma/api/debug.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/dma-debug.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/dma-direction.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/kmemcheck.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/mem_encrypt.h \
    $(wildcard include/config/arch/has/mem/encrypt.h) \
    $(wildcard include/config/amd/mem/encrypt.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/dma-mapping.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/xen/hypervisor.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/xen/arm/hypervisor.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/dma-fence.h \
    $(wildcard include/config/dma/fence/trace.h) \
  /home/lzg/DAS_code/top/DAS/driver/axidma.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/signal.h \
    $(wildcard include/config/proc/fs.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/dmaengine.h \
    $(wildcard include/config/async/tx/enable/channel/switch.h) \
    $(wildcard include/config/dma/engine.h) \
    $(wildcard include/config/rapidio/dma/engine.h) \
    $(wildcard include/config/async/tx/dma.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/uio.h \
    $(wildcard include/config/arch/has/uaccess/flushcache.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/uio.h \
  /home/lzg/DAS_code/top/DAS/driver/axidma_ioctl.h \

/home/lzg/DAS_code/top/DAS/driver/axidma_chrdev.o: $(deps_/home/lzg/DAS_code/top/DAS/driver/axidma_chrdev.o)

$(deps_/home/lzg/DAS_code/top/DAS/driver/axidma_chrdev.o):
