# Create work library
vlib work

# Compile Verilog
#     All Verilog files that are part of this design should have
#     their own "vlog" line below.
vlog "./DE1_SoC.sv"
vlog "./blackjack_score.sv"
vlog "./clock_divider.sv"
vlog "./deck_shuffler_control.sv"
vlog "./deck_shuffler_datapath.sv"
vlog "./game.sv"
vlog "./game_control.sv"
vlog "./game_datapath.sv"
vlog "./hand_drawer.sv"
vlog "./line_drawer_control.sv"
vlog "./line_drawer_datapath.sv"
vlog "./line_drawer_save.sv"
vlog "./VGA_framebuffer.sv"
vlog "./game_tb.sv"
vlog "./seg7.sv"
vlog "./DE1_SoC_tb.sv"

# Call vsim to invoke simulator
#     Make sure the last item on the line is the name of the
#     testbench module you want to execute.
vsim -voptargs="+acc" -t 1ps -lib work DE1_SoC_tb

# Source the wave do file
#     This should be the file that sets up the signal window for
#     the module you are testing.
do DE1_SoC_tb.do

# Set the window types
view wave
view structure
view signals

# Run the simulation
run -all

# End
