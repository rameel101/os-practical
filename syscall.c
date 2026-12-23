#include <stdio.h>
#include <stdlib.h>
#include <fcntl.h>
#include <unistd.h>

int main()
{
    int fd;
    char buffer[100];
    ssize_t bytesRead;

    
    fd = open("sample.txt", O_WRONLY | O_CREAT | O_TRUNC, 0644);

    if (fd < 0)
    {
        perror("Error opening file");
        exit(1);
    }

    
    char message[] = "Hello! This is a file system call demonstration in Linux.\n";

    write(fd, message, sizeof(message) - 1);

    printf("Data written successfully.\n");
    
    
    close(fd);

    
    fd = open("sample.txt", O_RDONLY);

    if (fd < 0)
    {
        perror("Error opening file for reading");
        exit(1);
    }

    
    bytesRead = read(fd, buffer, sizeof(buffer) - 1);

    if (bytesRead < 0)
    {
        perror("Error reading file");
        close(fd);
            exit(1);
    }

    buffer[bytesRead] = '\0';

   
    printf("\nContents of the file:\n");
    write(STDOUT_FILENO, buffer, bytesRead);

    
    close(fd);

    return 0;
}


