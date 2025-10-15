#!/usr/bin/env bash

# compile
iverilog -o sim0 serial_to_parallel.v serial_to_parallel_tb.v

# actual simulation
vvp sim0

# waveform viewing
gtkwave serial_to_parallel_tb.vcd