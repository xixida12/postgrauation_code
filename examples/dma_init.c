#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <errno.h>
#include <string.h>
#include <assert.h>

#include "libaxidma.h"          // Interface ot the AXI DMA library
#include "dma_init.h"          // Interface ot the AXI DMA library
#include "quenu_process.h"


axidma_dev_t axidma_device[AXIDMA_DEVICE_NUM];
struct dma_transfer trans[AXIDMA_DEVICE_NUM] = {0};
extern ring_buffer_t rb;


char axidma_device_path[2][30] = {  AXIDMA_DEV_PATH_0,
    AXIDMA_DEV_PATH_1};

int dma_init(int input_size)
{
    int rc = 0;  // 返回值
    int i;
    int num_transfers;
    int tx_channel, rx_channel;
    size_t tx_size, rx_size;

    const array_t *tx_chans[AXIDMA_DEVICE_NUM], *rx_chans[AXIDMA_DEVICE_NUM];
    struct axidma_video_frame transmit_frame, *tx_frame, receive_frame, *rx_frame;

    // Initialize the AXI DMA device
    for(i = 0; i < 2; i++){
        
        axidma_device[i] = axidma_init(axidma_device_path[i], i);
        if (axidma_device[i] == NULL) {
            fprintf(stderr, "Failed to initialize the AXI DMA %d device.\n", i);
            rc = 1;
            goto ret;
        }
        
        if(i==0){
            init_ring_buffer(&rb, axidma_device[i]);
        }

        trans[i].tx_size = input_size * 4;
        trans[i].rx_size = input_size * 4;
        // Map memory regions for the transmit and receive buffers
        trans[i].tx_buf = axidma_malloc(axidma_device[i], trans[i].tx_size);
        if (trans[i].tx_buf == NULL) {
            perror("Unable to allocate transmit buffer from the AXI DMA device.");
            rc = -1;
            goto destroy_axidma;
        }
        trans[i].rx_buf = axidma_malloc(axidma_device[i], trans[i].rx_size);
        if (trans[i].rx_buf == NULL) {
            perror("Unable to allocate receive buffer from the AXI DMA device");
            rc = -1;
            goto free_tx_buf;
        }

        // Get all the transmit and receive channels
        if (0) {
            //tx_chans[i] = axidma_get_vdma_tx(axidma_dev);
            //rx_chans[i] = axidma_get_vdma_rx(axidma_dev);
            //tx_frame = &transmit_frame;
            //rx_frame = &receive_frame;
        } else {
            tx_chans[i] = axidma_get_dma_tx(axidma_device[i]);
            rx_chans[i] = axidma_get_dma_rx(axidma_device[i]);
            tx_frame = NULL;
            rx_frame = NULL;
        }
        if (tx_chans[i]->len < 1) {
            fprintf(stderr, "Error: No transmit channels were found.\n");
            rc = -ENODEV;
            goto free_rx_buf;
        }
        if (rx_chans[i]->len < 1) {
            fprintf(stderr, "Error: No receive channels were found.\n");
            rc = -ENODEV;
            goto free_rx_buf;
        }

        // If the user didn't specify the channels, we assume that the transmit and
        // receive channels are the lowest numbered ones.
        //if (tx_channel == -1 && rx_channel == -1) {
        trans[i].tx_channel = tx_chans[i]->data[0];
        trans[i].rx_channel = rx_chans[i]->data[0];
        //}
        printf("Axidma%d Using transmit channel %d and receive channel %d.\n", i, trans[i].tx_channel, trans[i].rx_channel);

free_rx_buf:
        axidma_free(axidma_device[i], trans[i].rx_buf, trans[i].rx_size);
free_tx_buf:
        axidma_free(axidma_device[i], trans[i].tx_buf, trans[i].tx_size);

destroy_axidma:
        axidma_destroy(axidma_device[i]);
    }


    

ret:
    return rc;

}
