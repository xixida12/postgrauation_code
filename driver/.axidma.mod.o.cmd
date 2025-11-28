cmd_/home/lzg/DAS_code/top/DAS/driver/axidma.mod.o := /home/lzg/fmsh/FMQL/FMQL-Linux-SDK-Prj-20230801/gcc-linaro-7.3.1-2018.05-x86_64_arm-linux-gnueabihf/bin/arm-linux-gnueabihf-gcc -Wp,-MD,/home/lzg/DAS_code/top/DAS/driver/.axidma.mod.o.d  -nostdinc -isystem /home/lzg/fmsh/FMQL/FMQL-Linux-SDK-Prj-20230801/gcc-linaro-7.3.1-2018.05-x86_64_arm-linux-gnueabihf/bin/../lib/gcc/arm-linux-gnueabihf/7.3.1/include -I/opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include -I./arch/arm/include/generated  -I/opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include -I./include -I/opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/uapi -I./arch/arm/include/generated/uapi -I/opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi -I./include/generated/uapi -include /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/kconfig.h  -I/home/lzg/DAS_code/top/DAS/driver -I/home/lzg/DAS_code/top/DAS/driver -D__KERNEL__ -mlittle-endian -Wall -Wundef -Wstrict-prototypes -Wno-trigraphs -fno-strict-aliasing -fno-common -fshort-wchar -Werror-implicit-function-declaration -Wno-format-security -std=gnu89 -fno-PIE -fno-dwarf2-cfi-asm -fno-ipa-sra -mabi=aapcs-linux -mno-thumb-interwork -mfpu=vfp -funwind-tables -marm -D__LINUX_ARM_ARCH__=7 -march=armv7-a -msoft-float -Uarm -fno-delete-null-pointer-checks -Wno-frame-address -Wno-format-truncation -Wno-format-overflow -Wno-int-in-bool-context -Os -Wno-maybe-uninitialized --param=allow-store-data-races=0 -DCC_HAVE_ASM_GOTO -Wframe-larger-than=1024 -fno-stack-protector -Wno-unused-but-set-variable -Wno-unused-const-variable -fomit-frame-pointer -fno-var-tracking-assignments -Wdeclaration-after-statement -Wno-pointer-sign -fno-strict-overflow -fconserve-stack -Werror=implicit-int -Werror=strict-prototypes -Werror=date-time -Werror=incompatible-pointer-types -Werror=designated-init  /home/lzg/DAS_code/top/DAS/include -Werror -ggdb  -DKBUILD_BASENAME='"axidma.mod"'  -DKBUILD_MODNAME='"axidma"' -DMODULE  -c -o /home/lzg/DAS_code/top/DAS/driver/axidma.mod.o /home/lzg/DAS_code/top/DAS/driver/axidma.mod.c

source_/home/lzg/DAS_code/top/DAS/driver/axidma.mod.o := /home/lzg/DAS_code/top/DAS/driver/axidma.mod.c

deps_/home/lzg/DAS_code/top/DAS/driver/axidma.mod.o := \
    $(wildcard include/config/module/unload.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/module.h \
    $(wildcard include/config/modules.h) \
    $(wildcard include/config/sysfs.h) \
    $(wildcard include/config/modules/tree/lookup.h) \
    $(wildcard include/config/livepatch.h) \
    $(wildcard include/config/unused/symbols.h) \
    $(wildcard include/config/module/sig.h) \
    $(wildcard include/config/generic/bug.h) \
    $(wildcard include/config/kallsyms.h) \
    $(wildcard include/config/smp.h) \
    $(wildcard include/config/tracepoints.h) \
    $(wildcard include/config/tracing.h) \
    $(wildcard include/config/event/tracing.h) \
    $(wildcard include/config/ftrace/mcount/record.h) \
    $(wildcard include/config/constructors.h) \
    $(wildcard include/config/strict/module/rwx.h) \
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
  /home/lzg/fmsh/FMQL/FMQL-Linux-SDK-Prj-20230801/gcc-linaro-7.3.1-2018.05-x86_64_arm-linux-gnueabihf/lib/gcc/arm-linux-gnueabihf/7.3.1/include/stdarg.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/linkage.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/stringify.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/export.h \
    $(wildcard include/config/have/underscore/symbol/prefix.h) \
    $(wildcard include/config/modversions.h) \
    $(wildcard include/config/module/rel/crcs.h) \
    $(wildcard include/config/trim/unused/ksyms.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/linkage.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/bitops.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/bitops.h \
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
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/stat.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/uapi/asm/stat.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/stat.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/time.h \
    $(wildcard include/config/arch/uses/gettimeoffset.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/seqlock.h \
    $(wildcard include/config/debug/lock/alloc.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/spinlock.h \
    $(wildcard include/config/debug/spinlock.h) \
    $(wildcard include/config/generic/lockbreak.h) \
    $(wildcard include/config/preempt.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/preempt.h \
    $(wildcard include/config/preempt/count.h) \
    $(wildcard include/config/debug/preempt.h) \
    $(wildcard include/config/preempt/lazy.h) \
    $(wildcard include/config/preempt/rt/base.h) \
    $(wildcard include/config/preempt/notifiers.h) \
  arch/arm/include/generated/asm/preempt.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/preempt.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/thread_info.h \
    $(wildcard include/config/thread/info/in/task.h) \
    $(wildcard include/config/debug/stack/usage.h) \
    $(wildcard include/config/debug/kmemleak.h) \
    $(wildcard include/config/have/arch/within/stack/frames.h) \
    $(wildcard include/config/hardened/usercopy.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/bug.h \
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
    $(wildcard include/config/compat.h) \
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
    $(wildcard include/config/highmem.h) \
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
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/bottom_half.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/spinlock_types.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/spinlock_types_raw.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/spinlock_types.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/lockdep.h \
    $(wildcard include/config/lockdep.h) \
    $(wildcard include/config/lock/stat.h) \
    $(wildcard include/config/lockdep/crossrelease.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/spinlock_types_nort.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/rwlock_types.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/spinlock.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/prefetch.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/processor.h \
    $(wildcard include/config/have/hw/breakpoint.h) \
    $(wildcard include/config/arm/errata/754327.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/hw_breakpoint.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/unified.h \
    $(wildcard include/config/arm/asm/unified.h) \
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
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/atomic.h \
    $(wildcard include/config/generic/atomic64.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/atomic.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/cmpxchg.h \
    $(wildcard include/config/cpu/sa110.h) \
    $(wildcard include/config/cpu/v6.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/cmpxchg-local.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/atomic-long.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/math64.h \
    $(wildcard include/config/arch/supports/int128.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/time64.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/time.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/uidgid.h \
    $(wildcard include/config/multiuser.h) \
    $(wildcard include/config/user/ns.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/highuid.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/kmod.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/umh.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/gfp.h \
    $(wildcard include/config/zone/dma.h) \
    $(wildcard include/config/zone/dma32.h) \
    $(wildcard include/config/zone/device.h) \
    $(wildcard include/config/numa.h) \
    $(wildcard include/config/pm/sleep.h) \
    $(wildcard include/config/memory/isolation.h) \
    $(wildcard include/config/compaction.h) \
    $(wildcard include/config/cma.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/mmdebug.h \
    $(wildcard include/config/debug/vm.h) \
    $(wildcard include/config/debug/vm/pgflags.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/mmzone.h \
    $(wildcard include/config/force/max/zoneorder.h) \
    $(wildcard include/config/zsmalloc.h) \
    $(wildcard include/config/memcg.h) \
    $(wildcard include/config/memory/hotplug.h) \
    $(wildcard include/config/flat/node/mem/map.h) \
    $(wildcard include/config/page/extension.h) \
    $(wildcard include/config/no/bootmem.h) \
    $(wildcard include/config/numa/balancing.h) \
    $(wildcard include/config/deferred/struct/page/init.h) \
    $(wildcard include/config/transparent/hugepage.h) \
    $(wildcard include/config/have/memory/present.h) \
    $(wildcard include/config/have/memoryless/nodes.h) \
    $(wildcard include/config/need/node/memmap/size.h) \
    $(wildcard include/config/have/memblock/node/map.h) \
    $(wildcard include/config/need/multiple/nodes.h) \
    $(wildcard include/config/have/arch/early/pfn/to/nid.h) \
    $(wildcard include/config/sparsemem/extreme.h) \
    $(wildcard include/config/memory/hotremove.h) \
    $(wildcard include/config/holes/in/zone.h) \
    $(wildcard include/config/arch/has/holes/memorymodel.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/wait.h \
  arch/arm/include/generated/asm/current.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/current.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/wait.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/threads.h \
    $(wildcard include/config/nr/cpus.h) \
    $(wildcard include/config/base/small.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/numa.h \
    $(wildcard include/config/nodes/shift.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/nodemask.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/bitmap.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/string.h \
    $(wildcard include/config/binary/printf.h) \
    $(wildcard include/config/fortify/source.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/string.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/string.h \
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
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/errno.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/errno.h \
  arch/arm/include/generated/uapi/asm/errno.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/asm-generic/errno.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/asm-generic/errno-base.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/mutex.h \
    $(wildcard include/config/mutex/spin/on/owner.h) \
    $(wildcard include/config/debug/mutexes.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/osq_lock.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/debug_locks.h \
    $(wildcard include/config/debug/locking/api/selftests.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/rwsem.h \
    $(wildcard include/config/rwsem/spin/on/owner.h) \
    $(wildcard include/config/rwsem/generic/spinlock.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/err.h \
  arch/arm/include/generated/asm/rwsem.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/rwsem.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/srcu.h \
    $(wildcard include/config/tiny/srcu.h) \
    $(wildcard include/config/srcu.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/rcupdate.h \
    $(wildcard include/config/preempt/rcu.h) \
    $(wildcard include/config/rcu/stall/common.h) \
    $(wildcard include/config/no/hz/full.h) \
    $(wildcard include/config/rcu/nocb/cpu.h) \
    $(wildcard include/config/tasks/rcu.h) \
    $(wildcard include/config/tree/rcu.h) \
    $(wildcard include/config/tiny/rcu.h) \
    $(wildcard include/config/debug/objects/rcu/head.h) \
    $(wildcard include/config/hotplug/cpu.h) \
    $(wildcard include/config/prove/rcu.h) \
    $(wildcard include/config/rcu/boost.h) \
    $(wildcard include/config/arch/weak/release/acquire.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/cpumask.h \
    $(wildcard include/config/cpumask/offstack.h) \
    $(wildcard include/config/debug/per/cpu/maps.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/rcu_assign_pointer.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/rcutree.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/workqueue.h \
    $(wildcard include/config/debug/objects/work.h) \
    $(wildcard include/config/freezer.h) \
    $(wildcard include/config/wq/watchdog.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/timer.h \
    $(wildcard include/config/debug/objects/timers.h) \
    $(wildcard include/config/no/hz/common.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/ktime.h \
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
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/smp.h \
    $(wildcard include/config/up/late/init.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/llist.h \
    $(wildcard include/config/arch/have/nmi/safe/cmpxchg.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/smp.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/percpu.h \
    $(wildcard include/config/need/per/cpu/embed/first/chunk.h) \
    $(wildcard include/config/need/per/cpu/page/first/chunk.h) \
    $(wildcard include/config/have/setup/per/cpu/area.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/percpu.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/percpu.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/percpu-defs.h \
    $(wildcard include/config/debug/force/weak/per/cpu.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/topology.h \
    $(wildcard include/config/arm/cpu/topology.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/topology.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/sysctl.h \
    $(wildcard include/config/sysctl.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/rbtree.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/sysctl.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/elf.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/elf.h \
    $(wildcard include/config/vdso.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/auxvec.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/uapi/asm/auxvec.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/vdso_datapage.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/user.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/elf.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/uapi/linux/elf-em.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/kobject.h \
    $(wildcard include/config/uevent/helper.h) \
    $(wildcard include/config/debug/kobject/release.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/sysfs.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/kernfs.h \
    $(wildcard include/config/kernfs.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/idr.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/radix-tree.h \
    $(wildcard include/config/radix/tree/multiorder.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/kobject_ns.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/kref.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/refcount.h \
    $(wildcard include/config/refcount/full.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/moduleparam.h \
    $(wildcard include/config/alpha.h) \
    $(wildcard include/config/ia64.h) \
    $(wildcard include/config/ppc64.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/jump_label.h \
    $(wildcard include/config/jump/label.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/rbtree_latch.h \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/arch/arm/include/asm/module.h \
    $(wildcard include/config/arm/unwind.h) \
    $(wildcard include/config/arm/module/plts.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/asm-generic/module.h \
    $(wildcard include/config/have/mod/arch/specific.h) \
    $(wildcard include/config/modules/use/elf/rel.h) \
    $(wildcard include/config/modules/use/elf/rela.h) \
  /opt/petalinux/source/linux-xlnx-xlnx_rebase_v4.14_2018.3/include/linux/vermagic.h \
  include/generated/utsrelease.h \

/home/lzg/DAS_code/top/DAS/driver/axidma.mod.o: $(deps_/home/lzg/DAS_code/top/DAS/driver/axidma.mod.o)

$(deps_/home/lzg/DAS_code/top/DAS/driver/axidma.mod.o):
