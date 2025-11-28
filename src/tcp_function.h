#ifndef TCP_FUNCTION_H
#define TCP_FUNCTION_H

#include <stddef.h>  // for size_t
#include <bits/pthreadtypes.h>
#include <arpa/inet.h>
#include <stdatomic.h>

// 常量、宏定义和类型定义
#define FATAL do { fprintf(stderr, "Error at line %d, file %s (%d) [%s]\n", \
  __LINE__, __FILE__, errno, strerror(errno)); exit(1); } while(0)

#define MAP_SIZE 4096UL  // 映射的内存区大小（1MB）。
#define MAP_MASK (MAP_SIZE - 1)  // 掩码，用于对齐地址到页面边界。
#define BUFFER_SIZE 1024

// TCP重连相关常量
#define MAX_RECONNECT_ATTEMPTS 8640  // 最大重连尝试次数
#define RECONNECT_INTERVAL 10      // 重连间隔（秒）

typedef struct {
    uint32_t readAddr;
    //uint16_t *buf;
    uint32_t count;
    //int should_stop; // 控制线程退出的标志
} read_data_t;

// 消费者线程函数
void set_socket_nonblocking(int sock_fd);
int tcp_client_init(char *addr, short port);
void close_tcp_client();
void close_tcp_client_temp();


// TCP断线重连相关函数
int tcp_reconnect(void);
int is_tcp_connected(void);
void set_server_info(const char* ip, int port);
void tcp_connection_monitor(void);
void* tcp_monitor_thread(void* arg);
#endif // TCP_FUNCTION_H
