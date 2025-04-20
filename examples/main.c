#define _GNU_SOURCE  // 确保启用 GNU 扩展

#include <signal.h>
#include <string.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/socket.h>
#include <arpa/inet.h>
#include <fcntl.h>
#include <unistd.h>
#include <errno.h>
#include <sys/select.h>
#include <time.h>
#include <sys/mman.h>
#include <pthread.h>
#include <semaphore.h>
#include <sys/ioctl.h>
#include <sched.h>   // 包含 CPU 亲和性相关的函数
#include <sys/time.h>
#include <stdatomic.h>

#include "linux/sockios.h"
#include "tcp_function.h"
#include "quenu_process.h"
#include "libaxidma.h"          // Interface ot the AXI DMA library
#include "dma_init.h"          // Interface ot the AXI DMA library
#include "func_control.h"
#include "message.h"           // 添加对message.h的引用


#define CYCLE_INTERVAL_NS 1000000 // 100us
static atomic_bool first_trigger = ATOMIC_VAR_INIT(true);

shared_send_queue_t global_queue;
ring_buffer_t rb0, rb1;

static sem_t dma_sem0,dma_sem1;
static int fd_plint0 = -1;
static int fd_plint1 = -1;
int sock_fd;
read_data_t read_data;
struct timespec start_time, end_time;

// 消费者线程函数
void* consumer(void* arg) {

    /*struct sched_param param = {.sched_priority = sched_get_priority_max(SCHED_FIFO)};
    pthread_setschedparam(pthread_self(), SCHED_FIFO, &param);
    mlockall(MCL_CURRENT | MCL_FUTURE);*/
    
    while(1){
        monitor_and_send(sock_fd,&global_queue);
        usleep(5);
    }
    return NULL;
}

void* dma_trans(void* arg) {
    struct timespec next_cycle;
    int ret,flag1;
    struct timespec next_time;

    // 设置线程属性
    struct sched_param param = {.sched_priority = sched_get_priority_max(SCHED_FIFO)};
    pthread_setschedparam(pthread_self(), SCHED_FIFO, &param);
    mlockall(MCL_CURRENT | MCL_FUTURE);
 
    // 初始化定时基准
    clock_gettime(CLOCK_MONOTONIC, &next_time);
    next_time.tv_nsec += CYCLE_INTERVAL_NS;

    while (1) {
        // 计算下次触发时间
        next_time.tv_nsec += CYCLE_INTERVAL_NS;
        if (next_time.tv_nsec >= 1e9) {
            next_time.tv_sec += 1;
            next_time.tv_nsec -= 1e9;
        }

        // 执行DMA传输
        //ret = axidma_oneway_transfer(axidma_dev, trans.output_channel,dma_buffers[active_buf], D_TENDLENGTH * 4, true);
        fill_buffer(&rb0,axidma_device0, trans0.rx_channel);
        /*if (ret == 0) {
            // 立即切换缓冲区（关键操作）
            enqueue_data(&send_queue, dma_buffers[active_buf], D_TENDLENGTH * 4);
            active_buf = 1 - active_buf;
        } else {
            axidma_stop_transfer(axidma_dev, trans.output_channel);
        }*/

        // 精确等待到下一个周期
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next_time, NULL);
    }
   
    return NULL;
}


void* dma_trans0(void* arg) {
    int flag1;
    struct sched_param param = {.sched_priority = sched_get_priority_max(SCHED_FIFO)};
    pthread_setschedparam(pthread_self(), SCHED_FIFO, &param);
    mlockall(MCL_CURRENT | MCL_FUTURE);
    
    while (0) {

        // 等待中断触发 
        sem_wait(&dma_sem0);
        // 执行DMA传输
        fill_buffer(&rb0,axidma_device0, trans0.rx_channel);
        

    }
    return NULL;
}

void* dma_trans1(void* arg) {
    int flag1;
    struct sched_param param = {.sched_priority = sched_get_priority_max(SCHED_FIFO)};
    pthread_setschedparam(pthread_self(), SCHED_FIFO, &param);
    mlockall(MCL_CURRENT | MCL_FUTURE);
    
    while (0) {

        // 等待中断触发 
        sem_wait(&dma_sem1);
        // 执行DMA传输
        fill_buffer(&rb1,axidma_device1, trans1.rx_channel);
        

    }
    return NULL;
}

void* irq_thread0(void* arg) {
    int flag1,n=0;
    struct sched_param param = {.sched_priority = sched_get_priority_max(SCHED_FIFO)-1};
    pthread_setschedparam(pthread_self(), SCHED_FIFO, &param);
    mlockall(MCL_CURRENT | MCL_FUTURE);
    while (1) {
        if (read(fd_plint0, &flag1, sizeof(flag1)) < 0) {
            perror("read");
            break;
        }
        // 每次中断到达时触发DMA传输
        sem_post(&dma_sem0);
        //printf("IRQ0 triggered times: %d\n", n++);
    }
    return NULL;
}

void* irq_thread1(void* arg) {
    int flag1,n=0;
    struct sched_param param = {.sched_priority = sched_get_priority_max(SCHED_FIFO)-1};
    pthread_setschedparam(pthread_self(), SCHED_FIFO, &param);
    mlockall(MCL_CURRENT | MCL_FUTURE);
    while (1) {
        if (read(fd_plint1, &flag1, sizeof(flag1)) < 0) {
            perror("read");
            break;
        }
        // 每次中断到达时触发DMA传输
        sem_post(&dma_sem1);
        //printf("IRQ1 triggered times: %d\n", n++);
    }
    return NULL;
}

// 信号处理函数
void handle_signal(int sig) {
    printf("\n清理资源...\n");
    free_resources(&rb0, axidma_device0);
    free_resources(&rb1, axidma_device1);
    axidma_destroy(axidma_device0);
    axidma_destroy(axidma_device1);
    close_tcp_client();
    exit(0);
}

int main() {

    signal(SIGINT, handle_signal);
    tcp_client_init("192.168.31.137", 2020);
    //tcp_connection_monitor();  // 启动TCP连接监控
    dma_init(1024*1024);
    sleep(1); // 等待初始化完成
    init_shared_queue(&global_queue);
    init_ring_buffer(&rb0, axidma_device0, &global_queue);

    init_ring_buffer(&rb1, axidma_device1, &global_queue);
    soft_rst();
    set_trigger_cnt(CNT_LENGTH);

    if ((fd_plint0 = open("/dev/plint", O_RDONLY)) < 0) {
        perror("open /dev/plint");
        pthread_exit(NULL);
    }
    if ((fd_plint1 = open("/dev/plint_test", O_RDONLY)) < 0) {
        perror("open /dev/plint");
        pthread_exit(NULL);
    }
    // Initialize the semaphore
    if (sem_init(&dma_sem0, 0, 0) != 0) {
        perror("sem_init");
        exit(EXIT_FAILURE);
    }
    if (sem_init(&dma_sem1, 0, 0) != 0) {
        perror("sem_init");
        exit(EXIT_FAILURE);
    }


    //fill_buffer(&rb, axidma_dev, trans.output_channel, BUFFER_SIZE);
    sleep(5); // 等待初始化完成
    printf("DMA transfer initialized.\n");
    pthread_t monitor_thread, consumer_thread, message_thread, dma_trans0_thread,dma_trans1_thread,d_irq0_thread, d_irq1_thread,dma_trans_thread;


    // 创建线程 
    //pthread_create(&d_irq0_thread, NULL, irq_thread0, NULL);
    //pthread_create(&d_irq1_thread, NULL, irq_thread1, NULL);
    //pthread_create(&dma_trans0_thread, NULL, dma_trans0, NULL);
    //pthread_create(&dma_trans1_thread, NULL, dma_trans1, NULL);
    //pthread_create(&consumer_thread, NULL, consumer, NULL);
    pthread_create(&message_thread, NULL, message, NULL);
    pthread_create(&monitor_thread, NULL, tcp_monitor_thread, NULL);

    //pthread_create(&dma_trans_thread, NULL, dma_trans, NULL);

    /*cpu_set_t cpuset1;
    CPU_ZERO(&cpuset1);
    CPU_SET(0, &cpuset1);
    pthread_attr_setaffinity_np(dma_trans0_thread, sizeof(cpu_set_t), &cpuset1);

    cpu_set_t cpuset;
    CPU_ZERO(&cpuset);
    CPU_SET(1, &cpuset);
    pthread_attr_setaffinity_np(dma_trans1_thread, sizeof(cpu_set_t), &cpuset);

    // 等待线程结束
    pthread_join(d_irq0_thread, NULL);
    pthread_join(d_irq1_thread, NULL);
    pthread_join(consumer_thread, NULL);
    pthread_join(message_thread, NULL);
    pthread_join(dma_trans0_thread, NULL);
    pthread_join(dma_trans1_thread, NULL);*/
    pthread_join(message_thread, NULL);
     pthread_join(monitor_thread, NULL);

    return 0;
}

