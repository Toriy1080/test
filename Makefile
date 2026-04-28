CC=gcc

all: hello

hello: hello.o print.o
	$(CC) hello.o print.o -o hello

hello.o: hello.c print.h
	$(CC) -c hello.c

print.o: print.c print.h
	$(CC) -c print.c

clean:
	rm -f *.o hello
