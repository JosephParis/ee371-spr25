# Create work library
vlib work

# Compile Verilog
#     All Verilog files that are part of this design should have
#     their own "vlog" line below.
vlog "./task1.sv"
vlog "./task1_control.sv"
vlog "./task1_datapath.sv"
vlog "./seg7.sv"
vlog "./task1_tb.sv"
vlog "./task2.sv"
vlog "./task2_control2.sv"
vlog "./task2_datapath2.sv"
vlog "./task2_tb.sv"
vlog "./ram32x8.v"
vlog "./ram32x8_bb.v"
vlog "./ram32x8_tb.sv"
vlog "./ram.v"


# Call vsim to invoke simulator
#     Make sure the last item on the line is the name of the
#     testbench module you want to execute.
vsim -voptargs="+acc" -t 1ps -lib work task2_tb -Lf altera_mf_ver

# Source the wave do file
#     This should be the file that sets up the signal window for
#     the module you are testing.
do task2_tb.do

# Set the window types
view wave
view structure
view signals

# Run the simulation
run -all

# End
