PREFIX ?= /usr/local
INCS    = -I/usr/include
LIBS    = -L/usr/lib
CFLAGS  = -Wall -Wextra -O3 -fomit-frame-pointer ${INCS}
LDFLAGS = ${LIBS}
OBJ     = lur.o
BIN		= lur

all: ${BIN}
lur: ${OBJ}
	$(CC) -o $@ ${OBJ} ${LDFLAGS}
%.o: %.c
	$(CC) -c $(CFLAGS) $< -o $@
clean:
	rm -f ${BIN} ${OBJ}
install: all
	mkdir -p ${DESTDIR}${PREFIX}/bin
	cp -f lur ${DESTDIR}${PREFIX}/bin/lur
	chmod 755 ${DESTDIR}${PREFIX}/bin/lur

uninstall:
	rm -f ${DESTDIR}${PREFIX}/bin/lur

.PHONY: all clean install uninstall
