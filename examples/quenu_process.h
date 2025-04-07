#ifndef QUENU_PROCESS_H
#define QUENU_PROCESS_H


#include <pthread.h>
#include <stdint.h>
#include <stddef.h>
#include "libaxidma.h"
// 定义常量
#define NUM_BUFFERS 100         // 缓冲区数量
#define D_TENDLENGTH 40960      // DMA 传输长度
#define CNT_LENGTH 1000
#define BUFFER_SIZE (D_TENDLENGTH*4) // 每个缓冲区大小：240 KB

// 缓冲区状态枚举
typedef enum {
    BUFFER_FREE,      // 空闲状态，可供 DMA 填充
    BUFFER_FILLING,   // 填充中，DMA 正在使用
    BUFFER_READY      // 就绪状态，等待发送
} buffer_status_t;

// 发送队列节点结构
typedef struct queue_node {
    char* data;             // 指向环形缓冲区块的指针
    size_t total_length;    // 总长度，始终为 BUFFER_SIZE
    size_t sent_length;     // 已发送长度
    int buf_index;          // 缓冲区索引
    struct queue_node* next;// 指向下一个节点的指针
} queue_node_t;

// 发送队列结构
typedef struct {
    queue_node_t* front;    // 队列头部指针
    queue_node_t* rear;     // 队列尾部指针
    int count;              // 队列中的节点数量
    pthread_mutex_t mutex;  // 互斥锁，用于线程安全
    pthread_cond_t cond;    // 条件变量，用于同步
} queue_t;

// 环形缓冲区结构
typedef struct {
    void* buffers[NUM_BUFFERS]; // 缓冲区数组
    buffer_status_t status[NUM_BUFFERS]; // 每个缓冲区的状态
    int head;                       // 下一个待填充的缓冲区索引
    int free_count;                 // 空闲缓冲区计数
    queue_t send_queue;             // 发送队列
} ring_buffer_t;

// 函数声明

/**
 * 初始化环形缓冲区
 * @param rb 指向环形缓冲区的指针
 */
void init_ring_buffer(ring_buffer_t* rb,axidma_dev_t dev);

/**
 * 将缓冲区加入发送队列
 * @param rb 指向环形缓冲区的指针
 * @param buf_index 缓冲区索引
 */
void enqueue_buffer(ring_buffer_t* rb, int buf_index);

/**
 * 填充缓冲区，供 DMA 使用
 * @param rb 指向环形缓冲区的指针
 * @param axidma_dev DMA 设备句柄
 * @param trans_channel DMA 传输通道
 */
void fill_buffer(ring_buffer_t* rb, axidma_dev_t dev, int channel,size_t len_bytes);

/**
 * 处理发送队列中的数据，非阻塞发送
 * @param sock_fd 网络套接字文件描述符
 * @param rb 指向环形缓冲区的指针
 */
void process_send_queue(int sock_fd, ring_buffer_t* rb);

/**
 * 使用 select 监控并发送数据
 * @param sock_fd 网络套接字文件描述符
 * @param rb 指向环形缓冲区的指针
 */
void monitor_and_send(int sock_fd, ring_buffer_t* rb);

void free_ring_buffer(ring_buffer_t* rb,axidma_dev_t dev,size_t buffer_size);

ring_buffer_t rb;

#endif /* QUENU_PROCESS_H */