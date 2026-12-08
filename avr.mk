# Regras de build compartilhadas por todos os projetos.
# Uso, dentro da pasta de um projeto:  make | make flash | make disasm | make clean
# chip do Arduino Uno
MCU   ?= atmega328p
# clock de 16 MHz
F_CPU ?= 16000000UL
# porta serial do Uno (clone CH340)
PORT  ?= /dev/ttyUSB0
# velocidade do bootloader Optiboot
BAUD  ?= 115200

CC      = avr-gcc
OBJCOPY = avr-objcopy
CFLAGS  = -mmcu=$(MCU) -DF_CPU=$(F_CPU) -Os -Wall -Wextra -std=c11

SRC    := $(wildcard *.c)
TARGET := firmware

all: $(TARGET).hex size

# C -> .elf (pré-processa, compila, monta e linka com o startup do avr-libc)
$(TARGET).elf: $(SRC)
	$(CC) $(CFLAGS) -o $@ $^

# .elf -> .hex (Intel HEX, o formato que o avrdude envia ao bootloader)
$(TARGET).hex: $(TARGET).elf
	$(OBJCOPY) -O ihex $< $@

size: $(TARGET).elf
	avr-size $<

# grava via bootloader (protocolo STK500, -c arduino)
flash: $(TARGET).hex
	avrdude -c arduino -p $(MCU) -P $(PORT) -b $(BAUD) -U flash:w:$<

# mostra o assembly gerado
disasm: $(TARGET).elf
	avr-objdump -d $< | less

clean:
	rm -f $(TARGET).elf $(TARGET).hex

.PHONY: all size flash disasm clean
