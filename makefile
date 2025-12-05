CC=gcc
CFLAGS=-Wall -Wextra -O2
DBGFLAGS=-g -O0

SRCS = hello.c
OBJS = $(SRCS:.c=.o)
TARGET = hello

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $^

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

debug: CFLAGS=$(DBGFLAGS)
debug: clean $(TARGET)

clean:
	rm -f $(OBJS) $(TARGET)
