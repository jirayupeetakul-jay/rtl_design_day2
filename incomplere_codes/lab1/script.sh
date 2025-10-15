#!/usr/bin/env bash

# compile
iverilog -o sim0 register.v register_tb.v

# actual simulation
vvp sim0

# waveform viewing
gtkwave register_tb.vcd