CC      = xenon-gcc
OBJCOPY = xenon-objcopy
TARGET  = hello

CFLAGS  = -DXENON -m32 -mno-altivec -fno-pic -mpowerpc64 -mhard-float -O2 -Wall \
          -I$(DEVKITXENON)/usr/include
LDFLAGS = -n -T $(DEVKITXENON)/app.lds \
          -L$(DEVKITXENON)/xenon/lib/32 -L$(DEVKITXENON)/usr/lib \
          -u read -u _start -u exc_base
LIBS    = -lxenon -lm

all: $(TARGET).elf32

$(TARGET).elf: source/main.c
	$(CC) $(CFLAGS) source/main.c -o $@ $(LDFLAGS) $(LIBS)

$(TARGET).elf32: $(TARGET).elf
	$(OBJCOPY) -O elf32-powerpc --adjust-vma 0x80000000 $< $@

clean:
	rm -f $(TARGET).elf $(TARGET).elf32