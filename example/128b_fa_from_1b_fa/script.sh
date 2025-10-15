#!/usr/bin/env bash

# compile
iverilog -o sim0 full_adder_128bit.v full_adder_1bit.v full_adder_128bit_tb.v

# actual simulation
vvp sim0

# waveform viewing
gtkwave full_adder_128bit_tb.vcd