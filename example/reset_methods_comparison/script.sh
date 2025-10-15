#!/usr/bin/env bash

# compile
iverilog -o sim0 async_reset.v async_assert_sync_deassert.v sync_reset.v reset_compare_metastable_tb.v

# actual simulation
vvp sim0

# waveform viewing
gtkwave reset_compare_metastable_tb.vcd