#include <fcntl.h>
#include <unistd.h>

#define SIZE 65536

int 
ofile(const char * path)
{
    return open(path, O_RDONLY);
}

void 
rfile(int fd)
{
    char buffer[SIZE];
    ssize_t bytes;
    while ((bytes = read(fd, buffer, sizeof(buffer))) > 0)
    {
        ssize_t written = 0;
        while (written < bytes)
        {
            ssize_t W = write(1, buffer + written, (size_t)(bytes - written));
            if (W <= 0) { close(fd); return; }
            written += W;
        }
    }

    close(fd);
}

int 
main(int argc, char ** argv)
{
    for (int idx = 1; idx < argc; idx++)
    {
        int fd = ofile(argv[idx]);
        if (fd < 0) continue;
        rfile(fd);
    }
    return 0;
}
