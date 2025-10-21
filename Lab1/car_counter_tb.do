onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -label CLOCK_PERIOD /car_counter_tb/CLOCK_PERIOD
add wave -noupdate -label clock /car_counter_tb/clock
add wave -noupdate -label reset /car_counter_tb/reset
add wave -noupdate -label incr /car_counter_tb/incr
add wave -noupdate -label decr /car_counter_tb/decr
add wave -noupdate -label counter /car_counter_tb/count
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
quietly wave cursor active 0
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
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
WaveRestoreZoom {0 ps} {500 ps}
