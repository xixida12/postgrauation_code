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
#include <sched.h>
#include <sys/time.h>
#include <stdatomic.h>

#include "linux/sockios.h"
#include "tcp_function.h"
#include "quenu_process.h"
#include "libaxidma.h"
#include "dma_init.h"
#include "func_control.h"
#include "message.h"

// 常量定义
#define PACKET_SIZE 64       // 总数据包长度
#define HEADER_SIZE 8         // 帧头长度
#define COMMAND_POS 8        // 指令位置（第9个字节）
#define RECONNECT_DELAY 5    // 重连延迟时间（秒）

typedef struct {
    unsigned int is_open;    // 是否打开
    unsigned int channel_select;    // 通道选择
    unsigned int samping_mode;      // 采样模式
    unsigned int trigger_cnt; // 触发采集点数
    unsigned int trigger_window; // 触发窗口
    unsigned int T_sampling; // 采样频率
    unsigned int is_trigger;    // 是否输出触发信号
    unsigned int T_trigger;  // 周期
    unsigned int P_trigger;  // 脉宽
    unsigned int Delay_trigger;  // 延迟
} param_pause_t;

param_pause_t param_reload = {0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00};

// 声明外部变量
extern int sock_fd;

void* message(void* arg) {

    fd_set readfds;
    struct timeval tv;
    unsigned char recv_buf[PACKET_SIZE];
    struct timespec start, end;
    long elapsed_ns;
    double elapsed_ms;
    
    while (1) {
        // 检查连接状态，如果断开则等待重连
        if (!is_tcp_connected()) {
            printf("等待TCP连接恢复...\n");
            sleep(RECONNECT_DELAY);  // 增加延迟，避免过于频繁的检查
            continue;  // 直接返回循环开始，不执行后面的操作
        }
        
        // 只有在连接正常时才执行以下操作
        FD_ZERO(&readfds);
        FD_SET(sock_fd, &readfds);
        tv.tv_sec = 1;  // 设置超时
        tv.tv_usec = 0;
        memset(recv_buf, 0, sizeof(recv_buf));
        
        int ready = select(sock_fd + 1, &readfds, NULL, NULL, &tv);
        if (ready == -1) {
            perror("select");
            sleep(RECONNECT_DELAY);  // 增加延迟，避免过于频繁的错误打印
            continue;
        } else if (ready == 0) {
            // 超时，检查连接是否仍然有效
            if (!is_tcp_connected()) {
                continue;  // 连接已断开，等待重连
            }
            continue;  // 超时，继续等待
        }
    
        if (FD_ISSET(sock_fd, &readfds)) {
            ssize_t recv_len = recv(sock_fd, recv_buf, sizeof(recv_buf), 0);
    
            if (recv_len <= 0) {
                if (recv_len == 0) {
                    fprintf(stderr, "Connection closed by peer\n");
                    // 服务端关闭连接，调用close_tcp_client()函数设置tcp_connected为false，触发重连
                    close_tcp_client();
                } else {
                    perror("recv");
                }
                sleep(RECONNECT_DELAY);  // 增加延迟，避免过于频繁的错误打印
                continue;
            }
    
            // 打印原始数据
            /*printf("Raw Data (%zd bytes):\n", recv_len);
            for (int i = 0; i < recv_len; i++) {
                printf("%02X ", recv_buf[i]);
                if ((i+1) % 16 == 0) printf("\n");  // 每16字节换行
            }
            printf("\n");*/
    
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
                case 0x00: //开关指令，第九位0或1表示关或开
                    param_reload.is_open = (unsigned int)recv_buf[9];
                    set_collect_on(param_reload.is_open);
                    printf("Operation: Trans %s\n", param_reload.is_open ? "Start" : "Stop");
                    //set_end_flag();
                    break;
                case 0x01:
                    param_reload.channel_select = (unsigned int)recv_buf[10];
                    set_channel(param_reload.channel_select);
                    printf("Operation: Channel Select %d\n", param_reload.channel_select);

                    param_reload.samping_mode = (unsigned int)recv_buf[11];
                    //set_samping_mode(param_reload.samping_mode);
                    if(param_reload.samping_mode == 0x00){ //连续模式，设置采样频率
                        param_reload.T_sampling = ((unsigned int)recv_buf[19]) | 
                                                ((unsigned int)recv_buf[18] << 8) | 
                                                ((unsigned int)recv_buf[17] << 16) | 
                                                ((unsigned int)recv_buf[16] << 24); 
                        set_T_sampling(param_reload.T_sampling);
                        set_samping_mode(0x00);
                        printf("连续模式\n");
                        printf("Operation: Sampling Time %d\n", param_reload.T_sampling);
                    }else if(param_reload.samping_mode == 0x01){ //外触发模式，设置触发点数
                        param_reload.trigger_cnt = ((unsigned int)recv_buf[15]) | 
                                                ((unsigned int)recv_buf[14] << 8) | 
                                                ((unsigned int)recv_buf[13] << 16) | 
                                                ((unsigned int)recv_buf[12] << 24); 
                        param_reload.trigger_window =((unsigned int)recv_buf[19]) | 
                                                ((unsigned int)recv_buf[18] << 8) | 
                                                ((unsigned int)recv_buf[17] << 16) | 
                                                ((unsigned int)recv_buf[16] << 24);  
                        set_trigger_cnt(param_reload.trigger_cnt);
                        set_trigger_window(param_reload.trigger_window);
                        set_siganl_source(0x01);
                        set_samping_mode(0x01);
                        printf("外触发模式\n");
                        printf("Operation: Trigger Count %d, Trigger Window %d\n", 
                               param_reload.trigger_cnt, param_reload.trigger_window);
                        
                    } else if(param_reload.samping_mode == 0x02){ //内触发模式，设置触发点数，频率，脉宽
                        param_reload.trigger_cnt = ((unsigned int)recv_buf[15]) | 
                                                ((unsigned int)recv_buf[14] << 8) | 
                                                ((unsigned int)recv_buf[13] << 16) | 
                                                ((unsigned int)recv_buf[12] << 24);  
                        param_reload.T_trigger = ((unsigned int)recv_buf[23]) | 
                                                ((unsigned int)recv_buf[22] << 8) | 
                                                ((unsigned int)recv_buf[21] << 16) | 
                                                ((unsigned int)recv_buf[20] << 24);
                        param_reload.P_trigger = ((unsigned int)recv_buf[27]) | 
                                                ((unsigned int)recv_buf[26] << 8) | 
                                                ((unsigned int)recv_buf[25] << 16) | 
                                                ((unsigned int)recv_buf[24] << 24); 
                        param_reload.Delay_trigger = ((unsigned int)recv_buf[32]) | 
                                                ((unsigned int)recv_buf[31] << 8) | 
                                                ((unsigned int)recv_buf[30] << 16) | 
                                                ((unsigned int)recv_buf[29] << 24);
                        set_samping_mode(0x01); 
                        set_trigger_cnt(param_reload.trigger_cnt);
                        set_internal_trigger(param_reload.T_trigger, param_reload.P_trigger, param_reload.Delay_trigger);
                        set_siganl_source(0x00);
                        printf("内触发模式\n");
                        printf("Operation: Trigger Count %d, Trigger Time %d, Trigger Pulse %d, Trigger Delay %d\n", 
                               param_reload.trigger_cnt, param_reload.T_trigger, 
                               param_reload.P_trigger, param_reload.Delay_trigger);
                    } 
                    break;
                case 0x02://设置输出信号参数，输出脉冲周期，脉宽，延时
                    param_reload.T_trigger = ((unsigned int)recv_buf[23]) | 
                                              ((unsigned int)recv_buf[22] << 8) | 
                                              ((unsigned int)recv_buf[21] << 16) | 
                                              ((unsigned int)recv_buf[20] << 24);  
                    param_reload.P_trigger = ((unsigned int)recv_buf[27]) | 
                                              ((unsigned int)recv_buf[26] << 8) | 
                                              ((unsigned int)recv_buf[25] << 16) | 
                                              ((unsigned int)recv_buf[24] << 24);  
                    param_reload.Delay_trigger = ((unsigned int)recv_buf[32]) | 
                                              ((unsigned int)recv_buf[31] << 8) | 
                                              ((unsigned int)recv_buf[30] << 16) | 
                                              ((unsigned int)recv_buf[29] << 24);  
                    param_reload.is_trigger = (unsigned int)recv_buf[28];
                    set_output(param_reload.is_trigger);
                    printf("Operation: Output %s\n", param_reload.is_trigger ? "Start" : "Stop");
                    set_trigger_out(param_reload.T_trigger, param_reload.P_trigger, param_reload.Delay_trigger);
                    printf("Operation: Trigger Time %d, Trigger Pulse %d, Trigger Delay %d\n", 
                           param_reload.T_trigger, param_reload.P_trigger, param_reload.Delay_trigger);
                    break;
                default:
                    printf("Operation: Unknown Command (0x%02X)\n", command);
            }
            printf("--------------------------\n");
        }
    }
    return NULL;
} 
