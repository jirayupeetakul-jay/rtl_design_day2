#!/usr/bin/env bash

# compile (top_module + sub_module + testbench)
iverilog -o sim0 traffic_top.v timer_1s.v traffic_fsm.v traffic_top_tb.v

# actual simulation
vvp sim0

# waveform viewing
gtkwave traffic_top_tb.vcd