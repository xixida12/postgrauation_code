# DAS (Data Acquisition System) Project

## 简介
本项目实现了一个基于 Xilinx Zynq 平台的高性能数据采集与传输系统。利用 AXI DMA 进行 FPGA 与 ARM 之间的高速数据传输，并通过 TCP 协议将数据实时发送至上位机。

## 功能特性
*   **高速 DMA 传输**: 使用 Xilinx AXI DMA IP 核，支持零拷贝 (Zero-copy) 和分散/聚集 (Scatter-Gather) 传输。
*   **环形缓冲区管理**: 在用户空间实现了高效的环形缓冲区 (Ring Buffer)，确保数据采集的连续性，避免丢包。
*   **多线程并发**: 采用生产者-消费者模型，分离 DMA 数据接收线程和 TCP 网络发送线程。
*   **实时性优化**: 使用 `SCHED_FIFO` 实时调度策略和 `mlockall` 内存锁定，降低系统延迟。
*   **网络传输**: 支持 TCP 客户端模式，自动连接服务器并发送数据。

## 目录结构
*   `driver/`: AXI DMA Linux 内核驱动源码。
*   `lib/`: AXI DMA 用户空间库源码。
*   `src/`: DAS 主应用程序源码 (main, tcp, queue 等)。
*   `include/`: 头文件。
*   `build/`: 编译输出目录 (可执行文件, .ko, .so)。
*   `config.mk`: 编译配置文件 (交叉编译器路径等)。

## 编译环境
*   **硬件平台**: Xilinx Zynq-7000 系列 (如 Zedboard, ZC706 等)。
*   **操作系统**: Linux (基于 PetaLinux 或其他嵌入式 Linux 发行版)。
*   **内核版本**: 支持 Linux 4.x 及以上版本。
*   **交叉编译器**: 需要安装 ARM 交叉编译器 (如 `arm-linux-gnueabihf-gcc`)。

## 编译步骤
1.  **配置交叉编译器**:
    修改 `config.mk` 文件，设置 `CROSS_COMPILE` 和 `KBUILD_DIR` (内核源码路径)。
    ```makefile
    CROSS_COMPILE = arm-linux-gnueabihf-
    KBUILD_DIR = /path/to/linux-kernel
    ```

2.  **编译工程**:
    在工程根目录下执行：
    ```bash
    make
    ```
    编译成功后，所有产物将生成在 `build/` 目录下：
    *   `build/axidma.ko`: 内核驱动模块
    *   `build/libaxidma.so`: 共享库
    *   `build/main`: 主应用程序

3.  **清理工程**:
    ```bash
    make clean
    ```

## 运行说明
1.  **加载驱动**:
    将 `build/axidma.ko` 拷贝到开发板，并加载：
    ```bash
    insmod axidma.ko
    ```
    *注意：设备树 (Device Tree) 中必须包含对应的 `xlnx,axidma-chrdev` 节点配置。*

2.  **运行应用程序**:
    将 `build/main` 和 `build/libaxidma.so` 拷贝到开发板。
    确保库路径包含在 `LD_LIBRARY_PATH` 中，或直接运行：
    ```bash
    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:.
    ./main
    ```

## 配置说明
*   **TCP 服务器配置**: 在 `src/tcp_function.c` 中修改默认服务器 IP 和端口，或通过代码逻辑动态配置。
*   **缓冲区大小**: 在 `src/quenu_process.h` 中定义了 `BUFFER_SIZE` 和缓冲区数量。

## 许可证
本项目基于开源项目 [xilinx_axidma](https://github.com/bperez77/xilinx_axidma) 开发。

## License (MIT)

The MIT License (MIT)

Copyright (c) 2015-2016 Brandon Perez <bmperez@andrew.cmu.edu> <br>
Copyright (c) 2015-2016 Jared Choi 

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.