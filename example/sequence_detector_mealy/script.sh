#!/usr/bin/env bash

# compile
iverilog -o sim0 seq_detector_011_mealy.v seq_detector_011_mealy_tb.v

# actual simulation
vvp sim0

# waveform viewing
gtkwave seq_detector_011_mealy_tb.vcd