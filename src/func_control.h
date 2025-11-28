#ifndef FUNC_CONTROL_H
#define FUNC_CONTROL_H

#include <stdint.h>     // 用于uint32_t类型定义
#include "libaxidma.h"  // 包含XPAR_BRAM_0_BASEADDR等硬件地址定义

#ifdef __cplusplus
extern "C" {
#endif
#define XPAR_BRAM_0_BASEADDR   0x43c00000

void set_reset();
void set_collect_on(int is_collect);
void set_reload();
void set_channel(int channel);
void set_siganl_source(int siganl_source);
void set_samping_mode(int samping_mode);
void set_T_sampling(int T_sampling);
void set_trigger_cnt(int trigger_cnt);
void set_trigger_window(int trigger_window);
void set_internal_trigger(int T_trigger, int P_trigger, int Delay_trigger);
void set_output(int is_output);
void set_output_reload();
void set_trigger_out(int T_trigger, int P_trigger, int Delay_trigger);


#ifdef __cplusplus
}
#endif

#endif /* FUNC_CONTROL_H */