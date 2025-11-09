#include <pthread.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <arpa/inet.h> 
#include <fcntl.h>
#include <netinet/tcp.h>
#include <stdatomic.h>
#include "quenu_process.h"
#include "libaxidma.h"
#include "dma_init.h"
#include "tcp_function.h"


extern int sock_fd;

// 全局变量
static atomic_bool tcp_connected = ATOMIC_VAR_INIT(false);
static char server_ip[16] = "192.168.31.137";  // 默认服务器IP
static int server_port = 2020;                  // 默认服务器端口

// 设置 socket 为非阻塞
void set_socket_nonblocking(int sock_fd) {
    int flags = fcntl(sock_fd, F_GETFL, 0);
    if (flags == -1) {
        perror("fcntl(F_GETFL) failed");
        return;
    }

    if (fcntl(sock_fd, F_SETFL, flags | O_NONBLOCK) == -1) {
        perror("fcntl(F_SETFL) failed");
    }
}

// 设置服务器信息
void set_server_info(const char* ip, int port) {
    strncpy(server_ip, ip, sizeof(server_ip) - 1);
    server_port = port;
}

// 检查TCP连接状态
int is_tcp_connected(void) {
    return atomic_load(&tcp_connected);
}

int tcp_client_init(char *addr, short port) {
    struct sockaddr_in server_addr;
    int sndbuf_size;
    socklen_t optlen = sizeof(sndbuf_size);

    // 保存服务器信息，用于重连
    set_server_info(addr, port);

    bzero(&server_addr, sizeof(server_addr));
    server_addr.sin_family = AF_INET;
    server_addr.sin_port = htons(port);
    server_addr.sin_addr.s_addr = inet_addr(addr);

    // 创建套接字
    if ((sock_fd = socket(AF_INET, SOCK_STREAM, 0)) == -1) {
        perror("socket");
        atomic_store(&tcp_connected, false);
        return -1;
    }

    if (connect(sock_fd, (struct sockaddr *)&server_addr, sizeof(struct sockaddr)) == -1) {
        perror("connect");
        close(sock_fd);
        atomic_store(&tcp_connected, false);
        return -1;
    }

    set_socket_nonblocking(sock_fd);
    // 设置发送缓冲区大小为4MB（类型修正为int）
    sndbuf_size = 324000;
    if (setsockopt(sock_fd, SOL_SOCKET, SO_SNDBUF, &sndbuf_size, sizeof(sndbuf_size)) < 0) {
        perror("设置发送缓冲区失败");
        close(sock_fd);
        atomic_store(&tcp_connected, false);
        return -1;
    }

    // 禁用Nagle算法
    int flag = 1;
    if (setsockopt(sock_fd, IPPROTO_TCP, TCP_NODELAY, &flag, sizeof(flag)) < 0) {
        perror("设置TCP_NODELAY失败");
        close(sock_fd);
        atomic_store(&tcp_connected, false);
        return -1;
    }

    // 验证缓冲区设置（调试用）
    getsockopt(sock_fd, SOL_SOCKET, SO_SNDBUF, &sndbuf_size, &optlen);
    printf("Final发送缓冲区大小: %d 字节\n", sndbuf_size);

    printf("123Connected to server (IP: %s, Port: %d).\n", addr, port);
    atomic_store(&tcp_connected, true);
    return 0;
}



// TCP重连函数
int tcp_reconnect(void) {
    int attempts = 0;
    
    while (attempts < MAX_RECONNECT_ATTEMPTS) {
        printf("尝试重新连接到服务器 %s:%d (%d/%d)...\n", 
               server_ip, server_port, attempts + 1, MAX_RECONNECT_ATTEMPTS);
        
        // 关闭旧连接
        /*if (sock_fd >= 0) {
            close(sock_fd);
            sock_fd = -1;
        }*/
        
        // 尝试重新连接
        if (tcp_client_init(server_ip, server_port) == 0) {
            printf("成功重新连接到服务器\n");
            send(sock_fd, "RECONNECT", strlen("RECONNECT"), 0); // 发送重连通知
            return 0;  // 连接成功
        }
        
        attempts++;
        if (attempts < MAX_RECONNECT_ATTEMPTS) {
            sleep(RECONNECT_INTERVAL);  // 等待一段时间后重试
        }
    }
    
    printf("无法重新连接到服务器，已达到最大尝试次数\n");
    atomic_store(&tcp_connected, false);
    return -1;  // 连接失败
}

void close_tcp_client_temp() {
    if (sock_fd >= 0) {
        //close(sock_fd);
        sock_fd = -1;
    }
    atomic_store(&tcp_connected, false);
    //printf("Tcp_client_temp_closed!\n");
}

void close_tcp_client() {
    if (sock_fd >= 0) {
        close(sock_fd);
        sock_fd = -1;
    }
    atomic_store(&tcp_connected, false);
    printf("Tcp_client_closed!\n");
}

// TCP连接监控线程函数
void* tcp_monitor_thread(void* arg) {
    (void)arg; // 避免未使用参数警告
    static atomic_bool is_reconnecting = ATOMIC_VAR_INIT(false); // 1. 添加一个静态原子标志

    printf("tcp_monitor_thread start!\n");
    while (1) {
        // 检查连接状态
        if (!atomic_load(&tcp_connected)) {
            // 2. 检查是否已经在进行重连
            if (!atomic_exchange(&is_reconnecting, true)) {
                //printf("检测到TCP连接断开，开始重连...\n");
                tcp_reconnect();
                // 3. 重连结束后（无论成功失败），重置标志
                atomic_store(&is_reconnecting, false);
            }
        }
        
        // 每秒检查一次连接状态
        sleep(10); // 建议缩短检查间隔，以便更快响应
    }
    
    return NULL;
}

// 启动TCP连接监控
void tcp_connection_monitor(void) {
    pthread_t monitor_thread;
    pthread_create(&monitor_thread, NULL, tcp_monitor_thread, NULL);
    pthread_detach(monitor_thread); // 分离线程，使其在后台运行
}