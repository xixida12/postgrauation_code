#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "libaxidma.h"          // Local definitions

//reload 
void set_config(){
    int tem = read_from_address(XPAR_BRAM_0_BASEADDR);
    int tem_1 = tem | 0x4;
    int tem_0 = tem & (~0x4);
    write_to_address(XPAR_BRAM_0_BASEADDR,tem_0); //reload
    usleep(1);
    write_to_address(XPAR_BRAM_0_BASEADDR,tem_1);
    usleep(1);
    write_to_address(XPAR_BRAM_0_BASEADDR,tem_0);
}

//设置触发模式下，触发采集点数
int set_trigger_cnt(int trigger_cnt){

    write_to_address(XPAR_BRAM_0_BASEADDR+4,trigger_cnt); //trigger_cnt
    set_config();
    int tem = read_from_address(XPAR_BRAM_0_BASEADDR+4);
    if (tem != trigger_cnt) {
        printf("set_trigger_cnt error\n");
        return -1;
    }
    return 0;
}


//设置连续采集模式下，采样频率
int set_T_sampling(int T_sampling){

    write_to_address(XPAR_BRAM_0_BASEADDR + 8,T_sampling); //T_sampling
    set_config();
    int tem = read_from_address(XPAR_BRAM_0_BASEADDR + 8);
    if (tem != T_sampling) {
        printf("set_T_sampling error\n");
        return -1;
    }
    return 0;
}

//设置输出触发信号频率，脉宽
int set_trigger_out(int T_trigger, int P_trigger){
    int T_trigger_out = 125000000 / T_trigger;
    int P_trigger_out = P_trigger / 8;
    write_to_address(XPAR_BRAM_0_BASEADDR + 12, T_trigger_out); //T_sampling
    write_to_address(XPAR_BRAM_0_BASEADDR + 16, P_trigger_out); //T_sampling
    set_config();
    int tem = read_from_address(XPAR_BRAM_0_BASEADDR + 12);
    if (tem != T_trigger_out) {
        printf("set_T_trigger error\n");
        return -1;
    }
    tem = read_from_address(XPAR_BRAM_0_BASEADDR + 16);
    if (tem != P_trigger_out) {
        printf("set_P_trigger error\n");
        return -1;
    }

    return 0;
}

//set_channel
int set_channel(char channel){
    int tem;
    tem = read_from_address(XPAR_BRAM_0_BASEADDR);
    switch (channel) {
        case 0:
            tem = tem | 0x8; //  channel A
            break;
        case 1:
            tem = tem | 0x10; // channel B
            break;
        case 2:
            tem = tem | 0x18; // channel A and B
            break;
        default:
            printf("Invalid channel\n");
            return -1;
    }

    write_to_address(XPAR_BRAM_0_BASEADDR, tem);
    set_config();
    return 0;
}

//set_samping_mode
int set_samping_mode(char samping_mode){
    int tem;
    tem = read_from_address(XPAR_BRAM_0_BASEADDR);
    switch (samping_mode) {
        case 0:
            tem = tem & (~0x20);; //  连续采集
            break;
        case 1:
            tem = tem | 0x20; // 触发采集
            break;
        default:
            printf("Invalid channel\n");
            return -1;
    }

    write_to_address(XPAR_BRAM_0_BASEADDR, tem);
    set_config();
    return 0;
}

void soft_rst(){
    write_to_address(XPAR_BRAM_0_BASEADDR,0x0); 
    usleep(1);
    write_to_address(XPAR_BRAM_0_BASEADDR,0x1);
    usleep(1);
    write_to_address(XPAR_BRAM_0_BASEADDR,0x0); 
}

void set_begin_flag(){

    soft_rst();
    usleep(10);
    int tem = read_from_address(XPAR_BRAM_0_BASEADDR);
    int tem_1 = tem | 0x2;
    int tem_0 = tem & (~0x2);
    write_to_address(XPAR_BRAM_0_BASEADDR,tem_0); 
    usleep(1);
    write_to_address(XPAR_BRAM_0_BASEADDR,tem_1);
}

void set_end_flag(){
    int tem = read_from_address(XPAR_BRAM_0_BASEADDR);
    int tem_1 = tem | 0x2;
    int tem_0 = tem & (~0x2);
    write_to_address(XPAR_BRAM_0_BASEADDR,tem_0);
}


