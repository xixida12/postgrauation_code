#ifndef FUNC_CONTROL_H
#define FUNC_CONTROL_H

#include <stdint.h>     // 用于uint32_t类型定义
#include "libaxidma.h"  // 包含XPAR_BRAM_0_BASEADDR等硬件地址定义

#ifdef __cplusplus
extern "C" {
#endif

/// @brief 生成配置寄存器脉冲信号（0→1→0时序）
void set_config(void);

int set_trigger_cnt(int trigger_cnt);
int set_T_sampling(int T_sampling);
int set_trigger_out(int T_trigger, int P_trigger);
int set_samping_mode(char samping_mode);
int set_channel(char channel);
void set_begin_flag(void);
void set_end_flag(void);
void soft_rst(void);

#ifdef __cplusplus
}
#endif

#endif /* FUNC_CONTROL_H */