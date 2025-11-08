#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "libaxidma.h"          // Local definitions
#include "func_control.h"
//reset
void set_reset(){
    write_to_address(XPAR_BRAM_0_BASEADDR,0);
    usleep(1);
    write_to_address(XPAR_BRAM_0_BASEADDR,1);
    usleep(1);
    write_to_address(XPAR_BRAM_0_BASEADDR,0);
}

//collect_on
void set_collect_on(int is_collect){
    write_to_address(XPAR_BRAM_0_BASEADDR+4, is_collect);
}


//reload 
void set_reload(){
    write_to_address(XPAR_BRAM_0_BASEADDR+8,0); 
    usleep(1);
    write_to_address(XPAR_BRAM_0_BASEADDR+8,1);
    usleep(1);
    write_to_address(XPAR_BRAM_0_BASEADDR+8,0);
}

//set_channel
void set_channel(int channel){
    write_to_address(XPAR_BRAM_0_BASEADDR+12, channel);
    set_reload();
}

//set_siganl_source
void set_siganl_source(int siganl_source){
    write_to_address(XPAR_BRAM_0_BASEADDR+16, siganl_source);
    set_reload();
}

//set_samping_mode
void set_samping_mode(int samping_mode){
    write_to_address(XPAR_BRAM_0_BASEADDR+20, samping_mode);
    set_reload();
}

//set_T_sampling
void set_T_sampling(int T_sampling){
    write_to_address(XPAR_BRAM_0_BASEADDR+24, 125000000 / T_sampling);
    set_reload();
}

//set_trigger_cnt
void set_trigger_cnt(int trigger_cnt){
    write_to_address(XPAR_BRAM_0_BASEADDR+28, trigger_cnt);
    set_reload();
}

void set_trigger_window(int trigger_window){
    int T_trigger_window = trigger_window / 8;
    write_to_address(XPAR_BRAM_0_BASEADDR+64, T_trigger_window);
    set_reload();
}

//set_internal_trigger
void set_internal_trigger(int T_trigger, int P_trigger, int Delay_trigger){
    int T_trigger_out = 125000000 / T_trigger;
    int P_trigger_out = P_trigger / 8;
    int Delay_trigger_out = Delay_trigger / 8;
    write_to_address(XPAR_BRAM_0_BASEADDR + 32, T_trigger_out); 
    write_to_address(XPAR_BRAM_0_BASEADDR + 36, P_trigger_out); 
    write_to_address(XPAR_BRAM_0_BASEADDR + 60, Delay_trigger_out); 
    set_reload();
}

//set_output
void set_output(int is_output){
    write_to_address(XPAR_BRAM_0_BASEADDR+40, is_output);
    set_reload();
}

//set_output_reload
void set_output_reload(){
    write_to_address(XPAR_BRAM_0_BASEADDR+44,0);
    usleep(1);
    write_to_address(XPAR_BRAM_0_BASEADDR+44,1);
    usleep(1);
    write_to_address(XPAR_BRAM_0_BASEADDR+44,0);
}

//设置输出触发信号频率，脉宽
void set_trigger_out(int T_trigger, int P_trigger, int Delay_trigger){
    int T_trigger_out = 125000000 / T_trigger;
    int P_trigger_out = P_trigger / 8;
    int Delay_trigger_out = Delay_trigger / 8;
    write_to_address(XPAR_BRAM_0_BASEADDR + 48, T_trigger_out); //T_sampling
    write_to_address(XPAR_BRAM_0_BASEADDR + 52, P_trigger_out); //T_sampling
    write_to_address(XPAR_BRAM_0_BASEADDR + 56, Delay_trigger_out); //T_sampling
    set_output_reload();
}


