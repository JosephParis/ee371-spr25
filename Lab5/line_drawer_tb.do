onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /line_drawer_tb/clk
add wave -noupdate /line_drawer_tb/done
add wave -noupdate /line_drawer_tb/reset
add wave -noupdate /line_drawer_tb/x
add wave -noupdate /line_drawer_tb/y
add wave -noupdate /line_drawer_tb/x0
add wave -noupdate /line_drawer_tb/x1
add wave -noupdate /line_drawer_tb/y0
add wave -noupdate /line_drawer_tb/y1
add wave -noupdate /line_drawer_tb/test_num
add wave -noupdate -expand -group top_line_drawer /line_drawer_tb/dut/clk
add wave -noupdate -expand -group top_line_drawer /line_drawer_tb/dut/done
add wave -noupdate -expand -group top_line_drawer /line_drawer_tb/dut/draw
add wave -noupdate -expand -group top_line_drawer /line_drawer_tb/dut/flip_axes
add wave -noupdate -expand -group top_line_drawer /line_drawer_tb/dut/is_steep
add wave -noupdate -expand -group top_line_drawer /line_drawer_tb/dut/load_points
add wave -noupdate -expand -group top_line_drawer /line_drawer_tb/dut/load_regs
add wave -noupdate -expand -group top_line_drawer /line_drawer_tb/dut/ready
add wave -noupdate -expand -group top_line_drawer /line_drawer_tb/dut/reset
add wave -noupdate -expand -group top_line_drawer /line_drawer_tb/dut/start
add wave -noupdate -expand -group top_line_drawer /line_drawer_tb/dut/swap_points
add wave -noupdate -expand -group top_line_drawer /line_drawer_tb/dut/update
add wave -noupdate -expand -group top_line_drawer /line_drawer_tb/dut/x
add wave -noupdate -expand -group top_line_drawer /line_drawer_tb/dut/x0
add wave -noupdate -expand -group top_line_drawer /line_drawer_tb/dut/x0_gt_x1
add wave -noupdate -expand -group top_line_drawer /line_drawer_tb/dut/x1
add wave -noupdate -expand -group top_line_drawer /line_drawer_tb/dut/xstart_eq_xend
add wave -noupdate -expand -group top_line_drawer /line_drawer_tb/dut/y
add wave -noupdate -expand -group top_line_drawer /line_drawer_tb/dut/y0
add wave -noupdate -expand -group top_line_drawer /line_drawer_tb/dut/y1
add wave -noupdate -expand -group Control /line_drawer_tb/dut/control/clk
add wave -noupdate -expand -group Control /line_drawer_tb/dut/control/done
add wave -noupdate -expand -group Control /line_drawer_tb/dut/control/draw
add wave -noupdate -expand -group Control /line_drawer_tb/dut/control/flip_axes
add wave -noupdate -expand -group Control /line_drawer_tb/dut/control/is_steep
add wave -noupdate -expand -group Control /line_drawer_tb/dut/control/load_points
add wave -noupdate -expand -group Control /line_drawer_tb/dut/control/load_regs
add wave -noupdate -expand -group Control /line_drawer_tb/dut/control/ns
add wave -noupdate -expand -group Control /line_drawer_tb/dut/control/ps
add wave -noupdate -expand -group Control /line_drawer_tb/dut/control/ready
add wave -noupdate -expand -group Control /line_drawer_tb/dut/control/reset
add wave -noupdate -expand -group Control /line_drawer_tb/dut/control/start
add wave -noupdate -expand -group Control /line_drawer_tb/dut/control/swap_points
add wave -noupdate -expand -group Control /line_drawer_tb/dut/control/update
add wave -noupdate -expand -group Control /line_drawer_tb/dut/control/x0_gt_x1
add wave -noupdate -expand -group Control /line_drawer_tb/dut/control/xstart_eq_xend
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/clk
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/cur_x
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/cur_y
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/delta_x
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/delta_y
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/draw
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/error
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/flip_axes
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/is_steep
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/load_points
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/load_regs
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/swap_points
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/update
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/x
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/x0
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/x0_gt_x1
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/x1
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/x_end
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/x_start
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/xstart_eq_xend
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/y
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/y0
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/y1
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/y_end
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/y_start
add wave -noupdate -expand -group Datapath /line_drawer_tb/dut/datapath/y_step
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {886635 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 131
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {13476850 ps}
