#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <errno.h>
#include <string.h>
#include <assert.h>

#include "libaxidma.h"          // Interface ot the AXI DMA library
#include "dma_init.h"          // Interface ot the AXI DMA library

axidma_dev_t axidma_dev;
struct dma_transfer trans;

int dma_init(int input_size)
{
    int rc = 0;  // 返回值
    const array_t *tx_chans, *rx_chans;

    // 解析输入参数
    memset(&trans, 0, sizeof(trans));

    // 初始化 AXIDMA 设备
    axidma_dev = axidma_init();
    if (axidma_dev == NULL) {
        fprintf(stderr, "Error: Failed to initialize the AXI DMA device.\n");
        return 1;
    }
    printf("Succeed to initialize the AXI DMA device.\n");

    // 获取 TX（发送）和 RX（接收）通道
    tx_chans = axidma_get_dma_tx(axidma_dev);
    if (tx_chans == NULL || tx_chans->len < 1) {
        fprintf(stderr, "Error: No transmit channels were found.\n");
        rc = -ENODEV;
        goto destroy_axidma;
    }

    rx_chans = axidma_get_dma_rx(axidma_dev);
    if (rx_chans == NULL || rx_chans->len < 1) {
        fprintf(stderr, "Error: No receive channels were found.\n");
        rc = -ENODEV;
        goto destroy_axidma;
    }

    // 如果用户没有指定通道，默认选择编号最低的通道
    /*if (trans.input_channel == -1) {
        trans.input_channel = tx_chans->data[0];
    }
    if (trans.output_channel == -1) {
        trans.output_channel = rx_chans->data[0];
    }*/

    // 硬编码发送和接收通道
    trans.input_channel = 0;
    trans.output_channel = 1;

    printf("AXI DMA File Transfer Info:\n");
    printf("\tTransmit Channel: %d\n", trans.input_channel);
    printf("\tReceive Channel: %d\n", trans.output_channel);

    // 设置传输数据大小
    trans.input_size = input_size * 4;
    trans.output_size = input_size * 4;
    
    // 分配 DMA 传输缓冲区
    trans.output_buf = axidma_malloc(axidma_dev, trans.output_size);
    if (trans.output_buf == NULL) {
        fprintf(stderr, "Error: Failed to allocate output buffer.\n");
        rc = -ENOMEM;
        goto destroy_axidma;
    }

    trans.input_buf = axidma_malloc(axidma_dev, trans.input_size);
    if (trans.input_buf == NULL) {
        fprintf(stderr, "Error: Failed to allocate input buffer.\n");
        rc = -ENOMEM;
        goto free_output_buf;
    }

printf("dma_init sucess\n");
    return 0;  // 返回错误代码
// 释放资源
free_output_buf:
    axidma_free(axidma_dev, &trans.output_buf, trans.output_size);

destroy_axidma:
    axidma_destroy(axidma_dev);

    return rc;  // 返回错误代码
}
