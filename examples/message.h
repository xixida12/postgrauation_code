#ifndef MESSAGE_H
#define MESSAGE_H

#include <pthread.h>
#include <stdatomic.h>
#include <time.h>

// 外部变量声明
extern int sock_fd;

// 函数声明
void* message(void* arg);

#endif // MESSAGE_H 