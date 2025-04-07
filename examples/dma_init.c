#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <errno.h>
#include <string.h>
#include <assert.h>

#include "libaxidma.h"          // Interface ot the AXI DMA library
#include "dma_init.h"          // Interface ot the AXI DMA library

axidma_dev_t axidma_device0,axidma_device1;
struct dma_transfer trans0,trans1;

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
        axidma_device0 = axidma0_init();
        if (axidma_device0 == NULL) {
            fprintf(stderr, "Failed to initialize the AXI DMA %d device.\n", 0);
            rc = 1;
            goto ret;
        }

        trans0.tx_size = input_size * 4;
        trans0.rx_size = input_size * 4;
        // Map memory regions for the transmit and receive buffers
        trans0.tx_buf = axidma_malloc(axidma_device0, trans0.tx_size);
        if (trans0.tx_buf == NULL) {
            perror("Unable to allocate transmit buffer from the AXI DMA device.");
            rc = -1;
            goto destroy_axidma0;
        }
        trans0.rx_buf = axidma_malloc(axidma_device0, trans0.rx_size);
        if (trans0.rx_buf == NULL) {
            perror("Unable to allocate receive buffer from the AXI DMA device");
            rc = -1;
            goto free_tx_buf0;
        }

        // Get all the transmit and receive channels
        if (0) {
            //tx_chans[i] = axidma_get_vdma_tx(axidma_dev);
            //rx_chans[i] = axidma_get_vdma_rx(axidma_dev);
            //tx_frame = &transmit_frame;
            //rx_frame = &receive_frame;
        } else {
            tx_chans[0] = axidma_get_dma_tx(axidma_device0);
            rx_chans[0] = axidma_get_dma_rx(axidma_device0);
            tx_frame = NULL;
            rx_frame = NULL;
        }
        if (tx_chans[0]->len < 1) {
            fprintf(stderr, "Error: No transmit channels were found.\n");
            rc = -ENODEV;
            goto free_rx_buf0;
        }
        if (rx_chans[0]->len < 1) {
            fprintf(stderr, "Error: No receive channels were found.\n");
            rc = -ENODEV;
            goto free_rx_buf0;
        }
        trans0.tx_channel = 0;//tx_chans[0]->data[0];
        trans0.rx_channel = 1;//rx_chans[0]->data[0];

        printf("Axidma%d Using transmit channel %d and receive channel %d.\n", 0, trans0.tx_channel, trans0.rx_channel);



        /*axidma_device1 = axidma1_init();
        if (axidma_device1 == NULL) {
            fprintf(stderr, "Failed to initialize the AXI DMA %d device.\n", 1);
            rc = 1;
            goto ret;
        }

        trans1.tx_size = input_size * 4;
        trans1.rx_size = input_size * 4;
        // Map memory regions for the transmit and receive buffers
        trans1.tx_buf = axidma_malloc(axidma_device1, trans1.tx_size);
        if (trans[1]->tx_buf == NULL) {
            perror("Unable to allocate transmit buffer from the AXI DMA device.");
            rc = -1;
            goto destroy_axidma1;
        }
        trans1.rx_buf = axidma_malloc(axidma_device1, trans1.rx_size);
        if (trans1.rx_buf == NULL) {
            perror("Unable to allocate receive buffer from the AXI DMA device");
            rc = -1;
            goto free_tx_buf1;
        }

        if (0) {
            //tx_chans[i] = axidma_get_vdma_tx(axidma_dev);
            //rx_chans[i] = axidma_get_vdma_rx(axidma_dev);
            //tx_frame = &transmit_frame;
            //rx_frame = &receive_frame;
        } else {
            tx_chans[1] = axidma_get_dma_tx(axidma_device1);
            rx_chans[1] = axidma_get_dma_rx(axidma_device1);
            tx_frame = NULL;
            rx_frame = NULL;
        }
        if (tx_chans[1]->len < 1) {
            fprintf(stderr, "Error: No transmit channels were found.\n");
            rc = -ENODEV;
            goto free_rx_buf1;
        }
        if (rx_chans[1]->len < 1) {
            fprintf(stderr, "Error: No receive channels were found.\n");
            rc = -ENODEV;
            goto free_rx_buf1;
        }

        // If the user didn't specify the channels, we assume that the transmit and
        // receive channels are the lowest numbered ones.
        //if (tx_channel == -1 && rx_channel == -1) {

        trans1.tx_channel = tx_chans[1]->data[0];
        trans1.rx_channel = rx_chans[1]->data[0];

        printf("Axidma%d Using transmit channel %d and receive channel %d.\n", 1, trans[1]->tx_channel, trans[1]->rx_channel);
*/
        return 0;

free_rx_buf0:
        axidma_free(axidma_device0, trans0.rx_buf, trans0.rx_size);
free_tx_buf0:
        axidma_free(axidma_device0, trans0.tx_buf, trans0.tx_size);

destroy_axidma0:
        axidma_destroy(axidma_device0);
    
free_rx_buf1:
        axidma_free(axidma_device1, trans1.rx_buf, trans1.rx_size);
free_tx_buf1:
        axidma_free(axidma_device1, trans1.tx_buf, trans1.tx_size);

destroy_axidma1:
        axidma_destroy(axidma_device1);

ret:
    return rc;


}
