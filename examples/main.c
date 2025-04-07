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


#define CYCLE_INTERVAL_NS 100000 // 100us
static atomic_bool first_trigger = ATOMIC_VAR_INIT(true);

#define MAXLENGTH 32768
#define PACKET_SIZE 64       // 总数据包长度
#define HEADER_SIZE 8         // 帧头长度
#define COMMAND_POS 8        // 指令位置（第9个字节）
static unsigned int rbuffer[MAXLENGTH] = {0};

ring_buffer_t rb;

static sem_t dma_sem0,dma_sem1;
static int fd_plint0 = -1;
static int fd_plint1 = -1;
int sock_fd;
read_data_t read_data;
struct timespec start_time, end_time;



void* message(void* arg) {
    fd_set readfds;
    struct timeval tv;
    unsigned char recv_buf[PACKET_SIZE ];
    struct timespec start, end;
    long elapsed_ns;
    double elapsed_ms;
    while (1) {
        FD_ZERO(&readfds);
        FD_SET(sock_fd, &readfds);
        tv.tv_sec = 1;  // 设置超时
        tv.tv_usec = 0;
        memset(recv_buf,0,sizeof(recv_buf));
        int ready = select(sock_fd + 1, &readfds, NULL, NULL, &tv);
        if (ready == -1) {
            perror("select");
            goto err;
        } else if (ready == 0) {
            sleep(1);
            continue;  // 超时，继续等待
        }
    
        if (FD_ISSET(sock_fd, &readfds)) {
                ssize_t recv_len = recv(sock_fd, recv_buf, sizeof(recv_buf), 0);
    
                if (recv_len <= 0) {
                    if (recv_len == 0) {
                        fprintf(stderr, "Connection closed by peer\n");
                    } else {
                        perror("recv");
                    }
                    goto err;
                }
    
                // 打印原始数据
                printf("Raw Data (%zd bytes):\n", recv_len);
                for (int i = 0; i < recv_len; i++) {
                    printf("%02X ", recv_buf[i]);
                    if ((i+1) % 16 == 0) printf("\n");  // 每16字节换行
                }
                printf("\n");
    
                // 检查数据包完整性
                if (recv_len != PACKET_SIZE) {
                    fprintf(stderr, "Invalid packet size: %zd (expected %d)\n", 
                           recv_len, PACKET_SIZE);
                    continue;
                }
    
                // 验证帧头
                int header_valid = 1;
                for (int i = 0; i < HEADER_SIZE; i++) {
                    if (recv_buf[i] != 0x55) {
                        header_valid = 0;
                        break;
                    }
                }
    
                if (!header_valid) {
                    fprintf(stderr, "Invalid frame header\n");
                    continue;
                }
    
                // 解析指令
                unsigned char command = recv_buf[COMMAND_POS];
                printf("----[ Parsed Command ]----\n");
                printf("Command Byte: %02X\n", command);
    
                // 处理指令
                switch(command) {
                    case 0x00:
                        set_end_flag();
                        printf("Operation: Trans Stop\n");
                        break;
                    case 0x01:
                        set_begin_flag();
                        printf("Operation: Trans Start\n");
                        break;
                    case 0x02:
                        //void *buffers = axidma_malloc(axidma_dev, 30000*4);
                        
                        clock_gettime(CLOCK_MONOTONIC, &start);
                        
                        //fill_buffer(&rb, axidma_dev, trans.output_channel,400);
                        axidma_oneway_transfer(axidma_device0, trans0.rx_channel, trans0.rx_buf, 1000*4, true);
                        //enqueue_data(&send_queue, trans.input_buf, 10000*4);
                        clock_gettime(CLOCK_MONOTONIC, &end);

                        // 计算时间差（纳秒）
                        elapsed_ns = (end.tv_sec - start.tv_sec) * 1000000000L + (end.tv_nsec - start.tv_nsec);
                        elapsed_ms = elapsed_ns / 1e6;
                        printf("fill_buffer execution time: %.6f ms (%ld ns)\n", elapsed_ms, elapsed_ns);
                        // 入队当前缓冲区（零拷贝）
                        
                        printf("Operation: Trans once time\n");
                        break;
                    default:
                        printf("Operation: Unknown Command (0x%02X)\n", command);
                }
                printf("--------------------------\n");
            
        }
    }
    return NULL;

    err: // 错误处理部分
    close(sock_fd);  // 关闭套接字
    return -1;       // 返回 -1 表示程序出错
}


// 消费者线程函数
void* consumer(void* arg) {

    /*struct sched_param param = {.sched_priority = sched_get_priority_max(SCHED_FIFO)};
    pthread_setschedparam(pthread_self(), SCHED_FIFO, &param);
    mlockall(MCL_CURRENT | MCL_FUTURE);*/
    
    while(1){
        monitor_and_send(sock_fd,&rb);
        usleep(5);
    }
    return NULL;
}

void* dma_trans(void* arg) {
    int flag1;
    struct sched_param param = {.sched_priority = sched_get_priority_max(SCHED_FIFO)};
    pthread_setschedparam(pthread_self(), SCHED_FIFO, &param);
    mlockall(MCL_CURRENT | MCL_FUTURE);
    
    while (1) {

        // 等待中断触发 
        
        // 执行DMA传输
        fill_buffer(&rb, axidma_device0, trans0.rx_channel, BUFFER_SIZE);
        sem_wait(&dma_sem0);

    }
    return NULL;
}

void* irq_thread(void* arg) {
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
        printf("IRQ triggered times: %d\n", n++);
    }
    return NULL;
}

/*void* irq_thread(void* arg) {
    int flag1,n;
    static bool first_interrupt = true;  // 静态变量标识是否为首次中断
    struct sched_param param = {.sched_priority = sched_get_priority_max(SCHED_FIFO)};
    pthread_setschedparam(pthread_self(), SCHED_FIFO, &param);

    while (1) {
        if (read(fd_plint, &flag1, sizeof(flag1)) < 0) {
            perror("read");
            break;
        }
        
        // 首次中断仅更新标志，不触发DMA
        if (first_interrupt) {
            first_interrupt = false;
            printf("First IRQ triggered, waiting for DMA transfer...\n");
        } 
        // 第二次及后续中断触发DMA
        else {
            sem_post(&dma_sem);
            printf("IRQ triggered times: %d\n", n++);
        }
    }
    return NULL;
}*/


void handle_sigint(int sig) {
    printf("\n捕获到 SIGINT 信号 Ctrl+C 执行清理操作...\n");
    // 执行清理操作，例如关闭资源、保存数据等
    //free_memory();
    //free_ring_buffer(&rb,axidma_dev,D_TENDLENGTH);
    //axidma_stop_transfer(axidma_dev, trans.output_channel);
    close_tcp_client();
    axidma_destroy(axidma_device0);
    //axidma_free(axidma_dev, &trans.output_buf, trans.output_size);

    exit(0);  // 正常退出
}

int main() {

    signal(SIGINT, handle_sigint);
    tcp_client_init("192.168.31.137", 2020);
    dma_init(1024);
    sleep(1); // 等待初始化完成
    init_ring_buffer(&rb,axidma_device0);
    soft_rst();
    set_length_cnt(D_TENDLENGTH,CNT_LENGTH);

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
    pthread_t consumer_thread, message_thread, dma_trans_thread, d_irq_thread;



    // 创建线程 
    pthread_create(&d_irq_thread, NULL, irq_thread, NULL);
    pthread_create(&dma_trans_thread, NULL, dma_trans, NULL);
    pthread_create(&consumer_thread, NULL, consumer, NULL);
    pthread_create(&message_thread, NULL, message, NULL);



    cpu_set_t cpuset1;
    CPU_ZERO(&cpuset1);
    CPU_SET(0, &cpuset1);
    pthread_attr_setaffinity_np(dma_trans_thread, sizeof(cpu_set_t), &cpuset1);

    cpu_set_t cpuset;
    CPU_ZERO(&cpuset);
    CPU_SET(1, &cpuset);
    pthread_attr_setaffinity_np(d_irq_thread, sizeof(cpu_set_t), &cpuset);

    // 等待线程结束
    pthread_join(d_irq_thread, NULL);
    pthread_join(consumer_thread, NULL);
    pthread_join(message_thread, NULL);
    pthread_join(dma_trans_thread, NULL);

    return 0;
}

