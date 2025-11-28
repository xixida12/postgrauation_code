#include <linux/module.h>
#include <linux/vermagic.h>
#include <linux/compiler.h>

MODULE_INFO(vermagic, VERMAGIC_STRING);
MODULE_INFO(name, KBUILD_MODNAME);

__visible struct module __this_module
__attribute__((section(".gnu.linkonce.this_module"))) = {
	.name = KBUILD_MODNAME,
	.init = init_module,
#ifdef CONFIG_MODULE_UNLOAD
	.exit = cleanup_module,
#endif
	.arch = MODULE_ARCH_INIT,
};

static const struct modversion_info ____versions[]
__used
__attribute__((section("__versions"))) = {
	{ 0x51014a06, __VMLINUX_SYMBOL_STR(module_layout) },
	{ 0x787f7532, __VMLINUX_SYMBOL_STR(cdev_del) },
	{ 0xcbc3f1f, __VMLINUX_SYMBOL_STR(kmalloc_caches) },
	{ 0x12da5bb2, __VMLINUX_SYMBOL_STR(__kmalloc) },
	{ 0xe339e6fa, __VMLINUX_SYMBOL_STR(cdev_init) },
	{ 0xf88c3301, __VMLINUX_SYMBOL_STR(sg_init_table) },
	{ 0x87b4cc60, __VMLINUX_SYMBOL_STR(of_property_read_string_helper) },
	{ 0x6b90a5e7, __VMLINUX_SYMBOL_STR(dma_release_from_dev_coherent) },
	{ 0xd8e484f0, __VMLINUX_SYMBOL_STR(register_chrdev_region) },
	{ 0x3673ab49, __VMLINUX_SYMBOL_STR(arm_dma_ops) },
	{ 0xc5617a27, __VMLINUX_SYMBOL_STR(of_count_phandle_with_args) },
	{ 0xe9f8596c, __VMLINUX_SYMBOL_STR(dma_buf_detach) },
	{ 0x403e6da8, __VMLINUX_SYMBOL_STR(device_destroy) },
	{ 0x28cc25db, __VMLINUX_SYMBOL_STR(arm_copy_from_user) },
	{ 0x9329e68f, __VMLINUX_SYMBOL_STR(of_device_is_compatible) },
	{ 0x7485e15e, __VMLINUX_SYMBOL_STR(unregister_chrdev_region) },
	{ 0x91715312, __VMLINUX_SYMBOL_STR(sprintf) },
	{ 0xb612eef4, __VMLINUX_SYMBOL_STR(of_dma_configure) },
	{ 0xa161aa21, __VMLINUX_SYMBOL_STR(__platform_driver_register) },
	{ 0xf4fa543b, __VMLINUX_SYMBOL_STR(arm_copy_to_user) },
	{ 0x612d880c, __VMLINUX_SYMBOL_STR(dma_alloc_from_dev_coherent) },
	{ 0xfa2a45e, __VMLINUX_SYMBOL_STR(__memzero) },
	{ 0x5f754e5a, __VMLINUX_SYMBOL_STR(memset) },
	{ 0xcf1aa51a, __VMLINUX_SYMBOL_STR(dma_request_slave_channel) },
	{ 0x27e1a049, __VMLINUX_SYMBOL_STR(printk) },
	{ 0x7fcec831, __VMLINUX_SYMBOL_STR(of_find_property) },
	{ 0x175606a5, __VMLINUX_SYMBOL_STR(dma_buf_put) },
	{ 0xfe38976a, __VMLINUX_SYMBOL_STR(dma_buf_get) },
	{ 0x47a34632, __VMLINUX_SYMBOL_STR(device_create) },
	{ 0x2f1f446a, __VMLINUX_SYMBOL_STR(dma_buf_unmap_attachment) },
	{ 0x2196324, __VMLINUX_SYMBOL_STR(__aeabi_idiv) },
	{ 0xffd0b0f0, __VMLINUX_SYMBOL_STR(cdev_add) },
	{ 0xc6cbbc89, __VMLINUX_SYMBOL_STR(capable) },
	{ 0xaf26042f, __VMLINUX_SYMBOL_STR(kmem_cache_alloc) },
	{ 0x9ffbf412, __VMLINUX_SYMBOL_STR(dma_buf_map_attachment) },
	{ 0xd070ebd, __VMLINUX_SYMBOL_STR(of_get_next_child) },
	{ 0xbea29526, __VMLINUX_SYMBOL_STR(xilinx_vdma_channel_set_config) },
	{ 0xcdf41fda, __VMLINUX_SYMBOL_STR(dma_buf_attach) },
	{ 0x5fd968de, __VMLINUX_SYMBOL_STR(dma_release_channel) },
	{ 0x37a0cba, __VMLINUX_SYMBOL_STR(kfree) },
	{ 0xe88da5b9, __VMLINUX_SYMBOL_STR(class_destroy) },
	{ 0xd70e514d, __VMLINUX_SYMBOL_STR(of_parse_phandle_with_args) },
	{ 0xde8ea6b7, __VMLINUX_SYMBOL_STR(dma_common_mmap) },
	{ 0x40c01c2f, __VMLINUX_SYMBOL_STR(__init_swait_queue_head) },
	{ 0xefd6cf06, __VMLINUX_SYMBOL_STR(__aeabi_unwind_cpp_pr0) },
	{ 0xc66e75bb, __VMLINUX_SYMBOL_STR(complete) },
	{ 0x4cfa3eb8, __VMLINUX_SYMBOL_STR(platform_driver_unregister) },
	{ 0xcb2e8d77, __VMLINUX_SYMBOL_STR(of_property_read_variable_u32_array) },
	{ 0xa46f2405, __VMLINUX_SYMBOL_STR(wait_for_completion_timeout) },
	{ 0x57c31c69, __VMLINUX_SYMBOL_STR(__class_create) },
	{ 0x29537c9e, __VMLINUX_SYMBOL_STR(alloc_chrdev_region) },
};

static const char __module_depends[]
__used
__attribute__((section(".modinfo"))) =
"depends=";


MODULE_INFO(srcversion, "D7A65A5FE5C0F4AC5AD064C");
