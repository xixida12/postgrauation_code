#include <pthread.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <arpa/inet.h> 
#include <fcntl.h>
#include <netinet/tcp.h>
#include "quenu_process.h"
#include "libaxidma.h"
#include "dma_init.h"

extern queue_t send_queue;
extern int sock_fd;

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

int tcp_client_init(char *addr, short port) {
    struct sockaddr_in server_addr;
    int sndbuf_size;
    socklen_t optlen = sizeof(sndbuf_size);

    bzero(&server_addr, sizeof(server_addr));
    server_addr.sin_family = AF_INET;
    server_addr.sin_port = htons(port);
    server_addr.sin_addr.s_addr = inet_addr(addr);

    // 创建套接字
    if ((sock_fd = socket(AF_INET, SOCK_STREAM, 0)) == -1) {
        perror("socket");
        return -1;
    }

    if (connect(sock_fd, (struct sockaddr *)&server_addr, sizeof(struct sockaddr)) == -1) {
        perror("connect");
        close(sock_fd);
        return -1;
    }

    set_socket_nonblocking(sock_fd);
    // 设置发送缓冲区大小为4MB（类型修正为int）
    sndbuf_size = 4 * 1024 * 1024;
    if (setsockopt(sock_fd, SOL_SOCKET, SO_SNDBUF, &sndbuf_size, sizeof(sndbuf_size)) < 0) {
        perror("设置发送缓冲区失败");
        close(sock_fd);
        return -1;
    }

    // 禁用Nagle算法
    int flag = 1;
    if (setsockopt(sock_fd, IPPROTO_TCP, TCP_NODELAY, &flag, sizeof(flag)) < 0) {
        perror("设置TCP_NODELAY失败");
        close(sock_fd);
        return -1;
    }

    // 验证缓冲区设置（调试用）
    getsockopt(sock_fd, SOL_SOCKET, SO_SNDBUF, &sndbuf_size, &optlen);
    printf("Final发送缓冲区大小: %d 字节\n", sndbuf_size);

    printf("Connected to server (IP: %s, Port: %d).\n", addr, port);
    return 0;
}

void close_tcp_client() {
    close(sock_fd);
    printf("Tcp_client_closed!\n");
}