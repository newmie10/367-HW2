SRCS = $(wildcard *.c)

PROGS = $(patsubst %.c,%,$(SRCS))

all: $(PROGS)

CFLAGS = -m32 -O0 -fno-toplevel-reorder -fno-mudflap -fno-mudflapth -fno-mudflapir -fno-omit-frame-pointer -fno-stack-protector -fno-pie -mpreferred-stack-boundary=2 -z execstack -no-pie -Wl,-z,norelro

%: %.c
	$(CC) $(CFLAGS)  -o $@ $< gadgets.o
