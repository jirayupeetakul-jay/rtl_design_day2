#!/usr/bin/env bash

# compile
iverilog -o sim0 up_down_cnt.v up_down_cnt_tb.v

# actual simulation
vvp sim0

# waveform viewing
gtkwave up_down_cnt_tb.vcd