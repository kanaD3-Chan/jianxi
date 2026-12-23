# 系统调用练习

用 C 语言演示 Linux 下最基础的文件 I/O 系统调用。

## 示例：`a.c`

代码见 [a.c](a.c)，读取同目录下的 [Stu.txt](Stu.txt)（内容为 `ciallo~`）。

调用流程：

1. `open("./Stu.txt", O_RDWR)`：以读写方式打开文件，返回文件描述符 `fd`；失败时打印错误并退出。
2. `read(fd, buf, sizeof(buf) - 1)`：从 `fd` 最多读取 127 字节到缓冲区，返回实际读到的字节数。
3. `printf`：输出读取字节数和缓冲区内容。
4. `close(fd)`：关闭文件描述符，释放资源。

## 编译与运行

```bash
cd syscalling
gcc -Wall -Wextra -o a a.c
./a
```

预期输出：

```text
ret=7
buf=ciallo~
```

> 编译生成的 `a` 已写入 `.gitignore`，不纳入版本管理。
