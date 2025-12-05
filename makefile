CC=gcc
CFLAGS=-Wall -Wextra -O2
DBGFLAGS=-g -O0

SRCS = main.c
TARGET = main

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $^

debug: CFLAGS=$(DBGFLAGS)
debug: clean $(TARGET)

clean:
	rm -f $(OBJS) $(TARGET)
