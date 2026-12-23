#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/stat.h>
#include <sys/types.h>
#include <unistd.h>

int main(void) {
  int fd = open("./Stu.txt", O_RDWR);
  if (fd == -1) {
    perror("open error");
    return EXIT_FAILURE;
  }

  char buf[128] = {0};
  int ret = read(fd, buf, sizeof(buf) - 1);
  printf("ret=%d\n", ret);
  printf("buf=%s\n", buf);
  close(fd);

  return EXIT_SUCCESS;
}
