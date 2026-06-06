# UART Transmitter

## Description

The UART Transmitter converts parallel 8-bit data into serial data according to the UART protocol.

## Inputs

- clk
- reset
- tx_start
- data_in

## Output

- tx

## UART Frame Format

Start Bit + 8 Data Bits + Stop Bit

Example:

0 01000001 1

Where:
- 0 = Start Bit
- 01000001 = Data ('A')
- 1 = Stop Bit