#!/usr/bin/env bash

# compile
iverilog -o sim0 reg_8b_w_en_2d_par.v reg_8b_w_en_2d_par_tb.v

# actual simulation
vvp sim0

# waveform viewing
gtkwave reg_8b_w_en_2d_par_tb.vcd