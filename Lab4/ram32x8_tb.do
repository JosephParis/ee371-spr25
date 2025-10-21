onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /task2_tb/CLOCK_PERIOD
add wave -noupdate /task2_tb/SW
add wave -noupdate /task2_tb/KEY
add wave -noupdate /task2_tb/HEX0
add wave -noupdate /task2_tb/HEX1
add wave -noupdate /task2_tb/LEDR
add wave -noupdate -expand -group Control /task2_tb/dut/control/done
add wave -noupdate -expand -group Control /task2_tb/dut/control/load_a
add wave -noupdate -expand -group Control /task2_tb/dut/control/load_regs
add wave -noupdate -expand -group Control /task2_tb/dut/control/low_greater_high
add wave -noupdate -expand -group Control /task2_tb/dut/control/mid_equals_a
add wave -noupdate -expand -group Control /task2_tb/dut/control/mid_less_a
add wave -noupdate -expand -group Control /task2_tb/dut/control/ns
add wave -noupdate -expand -group Control /task2_tb/dut/control/ps
add wave -noupdate -expand -group Control /task2_tb/dut/control/ready
add wave -noupdate -expand -group Control /task2_tb/dut/control/reset
add wave -noupdate -expand -group Control /task2_tb/dut/control/s
add wave -noupdate -expand -group Control /task2_tb/dut/control/search_high
add wave -noupdate -expand -group Control /task2_tb/dut/control/search_low
add wave -noupdate -expand -group Control /task2_tb/dut/control/set_mid
add wave -noupdate -expand -group Control /task2_tb/dut/control/success
add wave -noupdate -expand -group Datapath /task2_tb/dut/datapath/A
add wave -noupdate -expand -group Datapath /task2_tb/dut/datapath/SW
add wave -noupdate -expand -group Datapath /task2_tb/dut/datapath/clk
add wave -noupdate -expand -group Datapath /task2_tb/dut/datapath/found
add wave -noupdate -expand -group Datapath /task2_tb/dut/datapath/high
add wave -noupdate -expand -group Datapath /task2_tb/dut/datapath/mid
add wave -noupdate -expand -group Datapath /task2_tb/dut/datapath/low
add wave -noupdate -expand -group Datapath /task2_tb/dut/datapath/load_a
add wave -noupdate -expand -group Datapath /task2_tb/dut/datapath/load_regs
add wave -noupdate -expand -group Datapath /task2_tb/dut/datapath/loc
add wave -noupdate -expand -group Datapath /task2_tb/dut/datapath/low_greater_high
add wave -noupdate -expand -group Datapath /task2_tb/dut/datapath/mid_equals_a
add wave -noupdate -expand -group Datapath /task2_tb/dut/datapath/mid_less_a
add wave -noupdate -expand -group Datapath /task2_tb/dut/datapath/midq
add wave -noupdate -expand -group Datapath /task2_tb/dut/datapath/q
add wave -noupdate -expand -group Datapath /task2_tb/dut/datapath/ready
add wave -noupdate -expand -group Datapath /task2_tb/dut/datapath/search_high
add wave -noupdate -expand -group Datapath /task2_tb/dut/datapath/search_low
add wave -noupdate -expand -group Datapath /task2_tb/dut/datapath/set_mid
add wave -noupdate -expand -group Datapath /task2_tb/dut/datapath/success
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {552 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 301
configure wave -valuecolwidth 256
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
WaveRestoreZoom {0 ps} {706 ps}
