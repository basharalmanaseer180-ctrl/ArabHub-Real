## ArabHub PS4 - Real Makefile
TARGET := ArabHub
TITLE := ArabHub
TITLE_ID := ARAB00001

OBJS := source/main.o

EE_BIN := $(TARGET).elf
EE_BIN_PKD := eboot.bin

OO_PS4_TOOLCHAIN := /opt/openorbis
CC := $(OO_PS4_TOOLCHAIN)/bin/clang
LINKER := $(OO_PS4_TOOLCHAIN)/bin/ld.lld

CFLAGS := -target x86_64-pc-freebsd-elf -fPIC -funwind-tables -c
LDFLAGS := -m elf_x86_64 -pie -e _init

all: $(EE_BIN_PKD)

%.o: %.c
	$(CC) $(CFLAGS) -o $@ $<

$(EE_BIN): $(OBJS)
	$(LINKER) $(LDFLAGS) -o $@ $(OBJS) -L$(OO_PS4_TOOLCHAIN)/lib -lSceLibcInternal -lkernel -lSceVideoOut -lSceSystemService

$(EE_BIN_PKD): $(EE_BIN)
	$(OO_PS4_TOOLCHAIN)/bin/create-eboot -o $@ $<

clean:
	rm -f $(OBJS) $(EE_BIN) $(EE_BIN_PKD)
