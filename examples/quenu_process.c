#include <pthread.h>
#include <stdlib.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <errno.h>
#include <sys/select.h>
#include <unistd.h>
#include "quenu_process.h"
#include "libaxidma.h"
#include <stdbool.h>

// 初始化共享发送队列
void init_shared_queue(shared_send_queue_t *queue) {
    queue->front = NULL;
    queue->rear = NULL;
    queue->count = 0;
    pthread_mutex_init(&queue->mutex, NULL);
    pthread_cond_init(&queue->cond, NULL);
}

// 初始化环形缓冲区
void init_ring_buffer(ring_buffer_t *rb, axidma_dev_t dev, shared_send_queue_t *queue) {
    rb->buffer_size = BUFFER_SIZE;
    rb->queue = queue;
    rb->head = 0;
    rb->free_count = NUM_BUFFERS; // 环形缓冲区个数
    for (int i = 0; i < NUM_BUFFERS; i++) {
        rb->buffers[i] = axidma_malloc(dev, BUFFER_SIZE);
        if (rb->buffers[i] == NULL) {
            fprintf(stderr, "设备 %p 缓冲区%d分配失败\n", dev, i);
            continue;
        }
        rb->status[i] = BUFFER_FREE;
        //printf("设备 %p 缓冲区%d分配成功 @ %p\n", dev, i, rb->buffers[i]);
    }
    printf("设备 %p 缓冲区分配成功 @ %p\n", dev, rb->buffers[NUM_BUFFERS]);
}

// 将缓冲区加入共享队列
void enqueue_buffer(ring_buffer_t *rb, int buf_index) {
    queue_node_t *new_node = (queue_node_t*)malloc(sizeof(queue_node_t));
    new_node->data = (char*)rb->buffers[buf_index];
    new_node->total_length = rb->buffer_size;
    new_node->sent_length = 0;
    new_node->buf_index = buf_index;
    new_node->rb = rb;
    new_node->next = NULL;

    //pthread_mutex_lock(&rb->queue->mutex);
    if (rb->queue->rear == NULL) {
        rb->queue->front = rb->queue->rear = new_node;
    } else {
        rb->queue->rear->next = new_node;
        rb->queue->rear = new_node;
    }
    rb->queue->count++;
    //pthread_mutex_unlock(&rb->queue->mutex);
}

// 填充缓冲区并触发DMA传输
void fill_buffer(ring_buffer_t *rb, axidma_dev_t dev,int channel) {
    pthread_mutex_lock(&rb->queue->mutex);
    while (rb->status[rb->head] != BUFFER_FREE) {
        printf("等待空闲缓冲区\n");
        pthread_cond_wait(&rb->queue->cond, &rb->queue->mutex); // 等待空闲缓冲区
    }
    rb->status[rb->head] = BUFFER_FILLING; // 标记为填充中
    rb->free_count--;
    pthread_mutex_unlock(&rb->queue->mutex);
    //printf("begin to fill buffer %d\n", rb->head);
    
    axidma_oneway_transfer(dev, channel, rb->buffers[rb->head], BUFFER_SIZE, true);

    pthread_mutex_lock(&rb->queue->mutex);
    rb->status[rb->head] = BUFFER_READY; // 标记为就绪
    enqueue_buffer(rb, rb->head);
    rb->head = (rb->head + 1) % NUM_BUFFERS;
    pthread_mutex_unlock(&rb->queue->mutex);
}

// 处理发送队列（非阻塞）
void process_send_queue(int sock_fd, shared_send_queue_t *queue) {
    pthread_mutex_lock(&queue->mutex);
    queue_node_t *current = queue->front;
    pthread_mutex_unlock(&queue->mutex);

    while (current != NULL) {
        ssize_t sent = send(sock_fd, current->data + current->sent_length, 
                           current->total_length - current->sent_length, 0);
        if (sent == -1) {
            if (errno == EAGAIN || errno == EWOULDBLOCK) return;
            perror("发送失败");
            return;
        }

        pthread_mutex_lock(&queue->mutex);
        current->sent_length += sent;
        if (current->sent_length >= current->total_length) {
            // 移除节点并释放资源
            queue_node_t *temp = queue->front;
            queue->front = queue->front->next;
            if (queue->front == NULL) queue->rear = NULL;
            queue->count--;

            // 更新原始环形缓冲区状态
            ring_buffer_t *src_rb = temp->rb;
            src_rb->status[temp->buf_index] = BUFFER_FREE;
            src_rb->free_count++;
            pthread_cond_signal(&queue->cond);
            free(temp);
        }
        pthread_mutex_unlock(&queue->mutex);

        current = queue->front; // 处理下一个节点
    }
}


void monitor_and_send(int sock_fd, shared_send_queue_t *queue) {
    // 检查队列是否为空（线程安全）
    //pthread_mutex_lock(&queue->mutex);
    //bool is_empty = (queue->front == NULL);
    //pthread_mutex_unlock(&queue->mutex);
    
    if (queue->front == NULL) {
        return; // 队列为空，直接返回
    }

    // 使用 select 监听套接字可写事件
    fd_set write_fds;
    FD_ZERO(&write_fds);
    FD_SET(sock_fd, &write_fds);

    struct timeval timeout = {
        .tv_sec = 1,  // 1秒超时
        .tv_usec = 0
    };

    int ready = select(sock_fd + 1, NULL, &write_fds, NULL, &timeout);
    if (ready > 0 && FD_ISSET(sock_fd, &write_fds)) {
        process_send_queue(sock_fd, queue); // 处理发送队列
    }
}

/**
 * 释放环形缓冲区的所有内存
 * @param rb 指向环形缓冲区的指针
 */
// 释放资源
void free_resources(ring_buffer_t *rb, axidma_dev_t dev) {
    // 释放环形缓冲区内存
    for (int i = 0; i < NUM_BUFFERS; i++) {
        if (rb->buffers[i] != NULL) {
            axidma_free(dev, rb->buffers[i], rb->buffer_size);
        }
    }

    // 销毁队列互斥量和条件变量
    pthread_mutex_destroy(&rb->queue->mutex);
    pthread_cond_destroy(&rb->queue->cond);
}