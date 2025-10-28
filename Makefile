ROM_CFILES = more.c
ROM_AFILES = header.s commands.s

# header.s MUST be first in list of files!
extensions.rom: $(ROM_AFILES) $(ROM_CFILES)
	zcc +embedded --no-crt $^ -o $@ -m

clean:
	rm *.map *.rom *.bin > /dev/null
