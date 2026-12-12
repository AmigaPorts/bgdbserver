CC = m68k-amigaos-gcc
LHA = lha

bgdbserver: src/main.c src/breakpoint.h src/breakpoint.c src/slave.c src/common.h
	$(CC) -Os -fomit-frame-pointer -mcrt=nix20 src/*.c -o bgdbserver -s

# The Aminet archive: a bgdbserver drawer with the program, its readme and
# the license.
release: bgdbserver
	rm -rf build-aminet bgdbserver.lha
	mkdir -p build-aminet/bgdbserver
	cp bgdbserver bgdbserver.readme COPYING build-aminet/bgdbserver/
	cd build-aminet && $(LHA) aq ../bgdbserver.lha bgdbserver

clean:
	rm -rf bgdbserver build-aminet bgdbserver.lha

.PHONY: release clean
