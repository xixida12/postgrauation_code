#ifndef FUNC_CONTROL_H
#define FUNC_CONTROL_H

#include <stdint.h>     // 用于uint32_t类型定义
#include "libaxidma.h"  // 包含XPAR_BRAM_0_BASEADDR等硬件地址定义

#ifdef __cplusplus
extern "C" {
#endif

// 配置寄存器基础地址偏移说明:
// BASEADDR   : 控制寄存器 (通过0→1→0脉冲触发配置)
// BASEADDR+4 : 状态寄存器 (bit0=开始标志，bit1=结束标志)
// BASEADDR+8 : 传输长度寄存器
// BASEADDR+12: 数据计数寄存器

/// @brief 生成配置寄存器脉冲信号（0→1→0时序）
void set_config(void);

/// @brief 设置传输长度,数据计数并触发配置
/// @param tend_lenth 传输长度值（单位取决于硬件设计）
/// @param data_cnt 数据计数值（通常为传输数据量）
void set_length_cnt(uint32_t tend_length,uint32_t data_cnt);

/// @brief 软复位控制寄存器（0→1→0时序）
void soft_rst();

/// @brief 生成开始标志脉冲（低-高-低时序）
void set_begin_flag(void);

/// @brief 生成结束标志脉冲（高-低-高时序）
void set_end_flag(void);

#ifdef __cplusplus
}
#endif

#endif /* FUNC_CONTROL_H */