onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -label CLOCK_PERIOD /car_detection_tb/CLOCK_PERIOD
add wave -noupdate -label clock /car_detection_tb/clock
add wave -noupdate /car_detection_tb/reset
add wave -noupdate /car_detection_tb/outer
add wave -noupdate /car_detection_tb/inner
add wave -noupdate /car_detection_tb/enter
add wave -noupdate /car_detection_tb/exit
add wave -noupdate /car_detection_tb/dut/ps
add wave -noupdate /car_detection_tb/dut/ns
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {1535 ps} 0}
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
WaveRestoreZoom {1107 ps} {2107 ps}
