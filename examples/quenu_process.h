#ifndef QUENU_PROCESS_H
#define QUENU_PROCESS_H


#include <pthread.h>
#include <stdint.h>
#include <stddef.h>
#include "libaxidma.h"
// 定义常量
#define NUM_BUFFERS 100         // 缓冲区数量
#define D_TENDLENGTH 40000      // DMA 传输长度
#define CNT_LENGTH 1000
#define BUFFER_SIZE (D_TENDLENGTH*4) // 每个缓冲区大小：240 KB

// 缓冲区状态枚举
typedef enum {
    BUFFER_FREE,      // 空闲状态，可供 DMA 填充
    BUFFER_FILLING,   // 填充中，DMA 正在使用
    BUFFER_READY      // 就绪状态，等待发送
} buffer_status_t;

// 定义队列节点结构
typedef struct queue_node {
    char *data;             // 数据指针
    size_t total_length;    // 总数据长度
    size_t sent_length;     // 已发送长度
    int buf_index;          // 缓冲区索引
    struct queue_node *next;// 下一个节点指针
    struct ring_buffer *rb; // 所属环形缓冲区
} queue_node_t;

// 定义共享发送队列结构
typedef struct {
    queue_node_t *front;    // 队列头部
    queue_node_t *rear;     // 队列尾部
    int count;              // 元素计数
    pthread_mutex_t mutex;  // 互斥锁
    pthread_cond_t cond;    // 条件变量
} shared_send_queue_t;

// 定义环形缓冲区结构
typedef struct ring_buffer {
    void* buffers[NUM_BUFFERS];          // 缓冲区数组（示例使用4个缓冲区）
    buffer_status_t status[NUM_BUFFERS]; // 缓冲区状态
    int head;                 // 当前填充位置
    int free_count;           // 空闲缓冲区计数
    size_t buffer_size;       // 单个缓冲区大小
    shared_send_queue_t *queue; // 共享发送队列
} ring_buffer_t;

// 函数声明
void init_shared_queue(shared_send_queue_t *queue);
void init_ring_buffer(ring_buffer_t *rb, axidma_dev_t dev, shared_send_queue_t *queue);
void enqueue_buffer(ring_buffer_t *rb, int buf_index);
void fill_buffer(ring_buffer_t *rb,axidma_dev_t dev, int channel);
void process_send_queue(int sock_fd, shared_send_queue_t *queue);
void monitor_and_send(int sock_fd, shared_send_queue_t *queue);
void free_resources(ring_buffer_t *rb, axidma_dev_t dev);

#endif /* QUENU_PROCESS_H */