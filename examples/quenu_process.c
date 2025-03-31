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

// 初始化环形缓冲区
void init_ring_buffer(ring_buffer_t* rb,axidma_dev_t dev) {
    for (int i = 0; i < NUM_BUFFERS; i++) {
        rb->buffers[i] = axidma_malloc(dev, BUFFER_SIZE);
        if (rb->buffers[i] == NULL) {
            fprintf(stderr, "Error: Failed to allocate output buffer.\n");
            printf("分配缓冲区 %p failed \n", rb->buffers[i]);
        }
        printf("分配缓冲区 %p\n", rb->buffers[i]);
        rb->status[i] = BUFFER_FREE; // 初始化为空闲
    }
    printf("环形缓冲区初始化完成\n");
    rb->head = 0;
    rb->free_count = NUM_BUFFERS;
    rb->send_queue.front = NULL;
    rb->send_queue.rear = NULL;
    rb->send_queue.count = 0;
    pthread_mutex_init(&rb->send_queue.mutex, NULL);
    pthread_cond_init(&rb->send_queue.cond, NULL);

    
}

// 将缓冲区加入发送队列
void enqueue_buffer(ring_buffer_t* rb, int buf_index) {
    queue_node_t* new_node = (queue_node_t*)malloc(sizeof(queue_node_t));
    new_node->data = (char*)rb->buffers[buf_index];
    new_node->total_length = BUFFER_SIZE;
    new_node->sent_length = 0;
    new_node->buf_index = buf_index;
    new_node->next = NULL;

    //pthread_mutex_lock(&rb->send_queue.mutex);
    //printf("mutex_locked\n");
    if (rb->send_queue.rear == NULL) {
        rb->send_queue.front = rb->send_queue.rear = new_node;
    } else {
        rb->send_queue.rear->next = new_node;
        rb->send_queue.rear = new_node;
    }
    rb->send_queue.count++;
    //pthread_mutex_unlock(&rb->send_queue.mutex);
    //printf("mutex_unlocked\n");
}

// 填充缓冲区，供 DMA 使用
void fill_buffer(ring_buffer_t* rb, axidma_dev_t dev, int channel,size_t len_bytes) {
    pthread_mutex_lock(&rb->send_queue.mutex);
    /*while (rb->status[rb->head] != BUFFER_FREE) {
        printf("等待空闲缓冲区\n");
        pthread_cond_wait(&rb->send_queue.cond, &rb->send_queue.mutex); // 等待空闲缓冲区
    }*/
    //rb->status[rb->head] = BUFFER_FILLING; // 标记为填充中
    rb->free_count--;
    pthread_mutex_unlock(&rb->send_queue.mutex);

    //printf("begin to fill buffer %d\n", rb->head);
    // 执行 DMA 传输
     
    axidma_oneway_transfer(dev, channel, rb->buffers[rb->head], BUFFER_SIZE, true);
    /*int rc =
    if (rc < 0) {
        printf("DMA read transaction failed.\n");
        //axidma_free(dev, rb->buffers[rb->head], D_TENDLENGTH * 4);
    }*/
    
    pthread_mutex_lock(&rb->send_queue.mutex);
    //rb->status[rb->head] = BUFFER_READY; // 标记为就绪
    //printf("end to fill buffer %d\n", rb->head);
    enqueue_buffer(rb, rb->head); // 加入发送队列
    rb->head = (rb->head + 1) % NUM_BUFFERS; // 循环到下一个缓冲区
    pthread_mutex_unlock(&rb->send_queue.mutex);
}

// 处理发送队列中的数据，非阻塞发送
void process_send_queue(int sock_fd, ring_buffer_t* rb) {
    pthread_mutex_lock(&rb->send_queue.mutex);
    while (rb->send_queue.front != NULL) {
        queue_node_t* node = rb->send_queue.front;
        size_t remaining = node->total_length - node->sent_length;
        pthread_mutex_unlock(&rb->send_queue.mutex);

        ssize_t bytes_sent = send(sock_fd, node->data + node->sent_length, remaining, 0);
        if (bytes_sent == -1) {
            if (errno == EAGAIN || errno == EWOULDBLOCK) {
                return; // 套接字暂时不可写，等待下次
            } else {
                perror("发送失败");
                return;
            }
        }
        pthread_mutex_lock(&rb->send_queue.mutex);
        node->sent_length += bytes_sent;
        if (node->sent_length == node->total_length) {
            queue_node_t* temp = rb->send_queue.front;
            rb->send_queue.front = rb->send_queue.front->next;
            if (rb->send_queue.front == NULL) {
                rb->send_queue.rear = NULL;
            }
            rb->send_queue.count--;
            //rb->status[node->buf_index] = BUFFER_FREE; // 标记为空闲
            rb->free_count++; // 增加空闲计数
            pthread_cond_signal(&rb->send_queue.cond); // 通知 DMA 线程
            free(temp);
        }
        pthread_mutex_unlock(&rb->send_queue.mutex);
    }
    pthread_mutex_unlock(&rb->send_queue.mutex);
}

// 使用 select 监控并发送数据
void monitor_and_send(int sock_fd, ring_buffer_t* rb) {
    if (rb->send_queue.front == NULL) {
        return; // 队列为空，直接返回
    }
    fd_set writefds;
    FD_ZERO(&writefds);
    FD_SET(sock_fd, &writefds);

    struct timeval timeout;
    timeout.tv_sec = 1; // 1秒超时
    timeout.tv_usec = 0;

    int ready = select(sock_fd + 1, NULL, &writefds, NULL, &timeout);
    if (ready > 0 && FD_ISSET(sock_fd, &writefds)) {
        process_send_queue(sock_fd, rb); // 套接字可写，处理发送
    }
}

/**
 * 释放环形缓冲区的所有内存
 * @param rb 指向环形缓冲区的指针
 */
void free_ring_buffer(ring_buffer_t* rb,axidma_dev_t dev,size_t buffer_size) {
    // 锁定互斥锁以确保线程安全
    pthread_mutex_lock(&rb->send_queue.mutex);

    // 释放发送队列中的所有节点
    while (rb->send_queue.front != NULL) {
        queue_node_t* temp = rb->send_queue.front;
        rb->send_queue.front = rb->send_queue.front->next;
        free(temp); // 释放队列节点内存
    }
    rb->send_queue.rear = NULL;
    rb->send_queue.count = 0;

    // 解锁互斥锁
    pthread_mutex_unlock(&rb->send_queue.mutex);

    // 销毁互斥锁和条件变量
    pthread_mutex_destroy(&rb->send_queue.mutex);
    pthread_cond_destroy(&rb->send_queue.cond);

    // 释放缓冲区数组中的内存
    for (int i = 0; i < NUM_BUFFERS; i++) {
        if (rb->buffers[i] != NULL) {
            axidma_free(dev,rb->buffers[i],buffer_size*4); // 释放每个缓冲区的内存
            rb->buffers[i] = NULL;
        }
    }
}