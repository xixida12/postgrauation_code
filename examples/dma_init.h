#ifndef DMA_INIT_H
#define DMA_INIT_H

#include "libaxidma.h"          // Interface ot the AXI DMA library


struct dma_transfer {
    int tx_fd;           // The file descriptor for the input file
    int tx_channel;      // The channel used to send the data
    int tx_size;         // The amount of data to send
    void *tx_buf;        // The buffer to hold the input data
    int rx_fd;          // The file descriptor for the output file
    int rx_channel;     // The channel used to receive the data
    int rx_size;        // The amount of data to receive
    void *rx_buf;       // The buffer to hold the output
};
axidma_dev_t axidma_device[AXIDMA_DEVICE_NUM];
struct dma_transfer trans[AXIDMA_DEVICE_NUM];
int dma_init(int input_size);

#endif // SEND_DATA_H