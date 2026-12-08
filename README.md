# avr-bare-metal

Meus estudos de Arduino Uno (ATmega328P) em C puro, **sem a biblioteca do Arduino**:
registradores, toolchain AVR e, mais pra frente, protocolos, redes e segurança.

## Projetos

| # | Projeto | O que aprendi |
| --- | --- | --- |
| 01 | [blink](01-blink/) | Registradores de I/O (`DDRB`/`PORTB`), operações de bit, delay por *busy-wait*, startup do avr-libc, bootloader |

## Como usar

Requisitos (Arch Linux): `avr-gcc avr-libc avrdude`, e o usuário no grupo `uucp`.

```sh
cd 01-blink
make          # compila: blink.c -> firmware.elf -> firmware.hex
make flash    # grava no Uno via bootloader (/dev/ttyUSB0)
make disasm   # mostra o assembly gerado
make clean
```

Placa diferente? `make flash PORT=/dev/ttyACM0`

O arquivo `.clangd` configura o LSP para o alvo AVR (senão o clangd não acha `avr/io.h`).
