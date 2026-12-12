.PHONY: all clean

LIBUV_DIR=vendor/libuv-v1.53.0
LIBUV_PREFIX=$(CURDIR)/vendor/libuv-v1.53.0-build

CFLAGS=-Wall -Wextra -std=c11 -pedantic -Werror=vla -ggdb
LIBS=-I$(LIBUV_PREFIX)/include -L$(LIBUV_PREFIX)/lib -l:libuv.a

all: kilo report/report.pdf

kilo: kilo.c $(LIBUV_PREFIX)/lib/libuv.a
	$(CC) $(CFLAGS) kilo.c -o kilo $(LIBS)

$(LIBUV_PREFIX)/lib/libuv.a:
	mkdir -p $(LIBUV_PREFIX)
	cd $(LIBUV_DIR) && ./autogen.sh
	cd $(LIBUV_DIR) && ./configure --prefix=$(LIBUV_PREFIX)
	make -C $(LIBUV_DIR)
	make -C $(LIBUV_DIR) install

report/report.pdf: report/report.tex report/bibfile.bib
	cd report && latexmk -pdf report.tex

clean:
	git clean -fdx
