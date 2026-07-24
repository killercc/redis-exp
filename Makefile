CC     ?= gcc
CFLAGS  = -shared -fPIC -O2

.PHONY: all clean

all: lib/libcrc64.so

lib/libcrc64.so: lib/crc64.c lib/crcspeed.c
	$(CC) $(CFLAGS) -o $@ $^

clean:
	rm -f lib/libcrc64.so
