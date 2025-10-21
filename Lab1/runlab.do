# Create work library
vlib work

# Compile Verilog
#     All Verilog files that are part of this design should have
#     their own "vlog" line below.
vlog "./DE1_SoC.sv"
vlog "./parking_lot.sv"
vlog "./car_detection.sv"
vlog "./car_counter.sv"
vlog "./DE1_SoC_tb.sv"
vlog "./parking_lot_tb.sv"
vlog "./car_detection_tb.sv"
vlog "./car_counter_tb.sv"

# Call vsim to invoke simulator
#     Make sure the last item on the line is the name of the
#     testbench module you want to execute.
vsim -voptargs="+acc" -t 1ps -lib work car_counter_tb

# Source the wave do file
#     This should be the file that sets up the signal window for
#     the module you are testing.
do car_counter_tb.do

# Set the window types
view wave
view structure
view signals

# Run the simulation
run -all

# End
