#!/usr/bin/env bash

# compile
iverilog -o sim0 seq_detector_011_moore.v seq_detector_011_moore_tb.v

# actual simulation
vvp sim0

# waveform viewing
gtkwave seq_detector_011_moore_tb.vcd