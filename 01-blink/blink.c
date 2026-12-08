// Pisca o LED da placa (pino 13) sem a biblioteca do Arduino.
#define F_CPU 16000000UL      // o cristal do Uno roda a 16 MHz
#include <avr/io.h>           // nomes dos registradores (DDRB, PORTB...)
#include <util/delay.h>       // _delay_ms(): um loop que gasta ciclos de CPU

int main(void) {
    // O "pino 13" do Arduino é, no chip, o bit 5 da porta B (PB5).
    // DDRB = Data Direction Register B: bit 1 = saída, bit 0 = entrada.
    DDRB |= (1 << DDB5);

    while (1) {
        // PORTB: bit 1 = pino em 5V, bit 0 = pino em 0V.
        // ^= inverte o bit: liga/desliga.
        PORTB ^= (1 << PORTB5);
        _delay_ms(100);       // rápido de propósito, pra diferenciar do blink de fábrica (1s)
    }
}
