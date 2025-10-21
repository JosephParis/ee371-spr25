onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /task1_tb/CLOCK_PERIOD
add wave -noupdate /task1_tb/CLOCK_50
add wave -noupdate /task1_tb/SW
add wave -noupdate /task1_tb/KEY
add wave -noupdate /task1_tb/HEX0
add wave -noupdate /task1_tb/LEDR
add wave -noupdate -expand -group Control /task1_tb/dut/ctrl/s
add wave -noupdate -expand -group Control /task1_tb/dut/ctrl/A_0
add wave -noupdate -expand -group Control /task1_tb/dut/ctrl/A_equals_0
add wave -noupdate -expand -group Control /task1_tb/dut/ctrl/Load_A
add wave -noupdate -expand -group Control /task1_tb/dut/ctrl/right_shift_A
add wave -noupdate -expand -group Control /task1_tb/dut/ctrl/Done
add wave -noupdate -expand -group Control /task1_tb/dut/ctrl/result_0
add wave -noupdate -expand -group Control /task1_tb/dut/ctrl/result_incr
add wave -noupdate -expand -group Control /task1_tb/dut/ctrl/init_result
add wave -noupdate -expand -group Control /task1_tb/dut/ctrl/ps
add wave -noupdate -expand -group Control /task1_tb/dut/ctrl/ns
add wave -noupdate -expand -group Datapath /task1_tb/dut/datapath/Load_A
add wave -noupdate -expand -group Datapath /task1_tb/dut/datapath/right_shift_A
add wave -noupdate -expand -group Datapath /task1_tb/dut/datapath/result_0
add wave -noupdate -expand -group Datapath /task1_tb/dut/datapath/result_incr
add wave -noupdate -expand -group Datapath /task1_tb/dut/datapath/init_result
add wave -noupdate -expand -group Datapath /task1_tb/dut/datapath/SW
add wave -noupdate -expand -group Datapath /task1_tb/dut/datapath/A_0
add wave -noupdate -expand -group Datapath /task1_tb/dut/datapath/A_equals_0
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {192 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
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
WaveRestoreZoom {0 ps} {1 ns}
