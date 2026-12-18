
NASM = nasm
LD = ld

BUILD = build

SOURCE = core/asm/entry.asm
OBJECT = $(BUILD)/entry.o
BINARY = $(BUILD)/bubble-core

.PHONY: all run test clean inspect

all: $(BINARY)

$(BUILD):
	mkdir -p $(BUILD)

$(OBJECT): $(SOURCE) | $(BUILD)
	$(NASM) -f elf64 -Wall -Werror $< -o $@

$(BINARY): $(OBJECT)
	$(LD) -z noexecstack -o $@ $<

run: all
	./$(BINARY)

test: all
	./tests/smoke.sh

inspect: all
	file $(BINARY)
	readelf -h $(BINARY)
	objdump -d -Mintel $(BINARY)

clean:
	rm -rf $(BUILD)
