#ifndef DMA_INIT_H
#define DMA_INIT_H

#include "libaxidma.h"          // Interface ot the AXI DMA library

axidma_dev_t axidma_dev;
struct dma_transfer trans;
int dma_init(int input_size);

#endif // SEND_DATA_H