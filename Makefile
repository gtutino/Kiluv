.PHONY: clean

LIBUV_DIR=vendor/libuv-v1.53.0
LIBUV_PREFIX=$(CURDIR)/vendor/libuv-v1.53.0-build

CFLAGS=-Wall -Wextra -std=c99 -pedantic -Werror=vla -ggdb
LIBS=-I$(LIBUV_PREFIX)/include -L$(LIBUV_PREFIX)/lib -l:libuv.a

kilo: kilo.c $(LIBUV_PREFIX)/lib/libuv.a
	$(CC) $(CFLAGS) $(LIBS) kilo.c -o kilo

$(LIBUV_PREFIX)/lib/libuv.a:
	mkdir -p $(LIBUV_PREFIX)
	cd $(LIBUV_DIR) && ./autogen.sh
	cd $(LIBUV_DIR) && ./configure --prefix=$(LIBUV_PREFIX)
	make -C $(LIBUV_DIR)
	make -C $(LIBUV_DIR) install

clean:
	rm kilo
	rm -rf $(LIBUV_PREFIX)
