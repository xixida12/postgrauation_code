#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "libaxidma.h"          // Local definitions

//reload 

void set_config(){
    uint32_t tem = read_from_address(XPAR_BRAM_0_BASEADDR);
    uint32_t tem_1 = tem | 0x4;
    uint32_t tem_0 = tem & (~0x4);
    write_to_address(XPAR_BRAM_0_BASEADDR,tem_0); //reload
    usleep(1);
    write_to_address(XPAR_BRAM_0_BASEADDR,tem_1);
    usleep(1);
    write_to_address(XPAR_BRAM_0_BASEADDR,tem_0);
}

void set_length_cnt(uint32_t tend_length,uint32_t data_cnt){

    write_to_address(XPAR_BRAM_0_BASEADDR+8,tend_length); //t_tend lenth
    write_to_address(XPAR_BRAM_0_BASEADDR+12,data_cnt); //data_cnt
    set_config();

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
    uint32_t tem = read_from_address(XPAR_BRAM_0_BASEADDR);
    uint32_t tem_1 = tem | 0x2;
    uint32_t tem_0 = tem & (~0x2);
    write_to_address(XPAR_BRAM_0_BASEADDR,tem_0); 
    usleep(1);
    write_to_address(XPAR_BRAM_0_BASEADDR,tem_1);
}

void set_end_flag(){
    uint32_t tem = read_from_address(XPAR_BRAM_0_BASEADDR);
    uint32_t tem_1 = tem | 0x2;
    uint32_t tem_0 = tem & (~0x2);
    write_to_address(XPAR_BRAM_0_BASEADDR,tem_0);
}


