onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group DE1_SoC /DE1_SoC_tb/CLOCK_50
add wave -noupdate -expand -group DE1_SoC /DE1_SoC_tb/HEX0
add wave -noupdate -expand -group DE1_SoC /DE1_SoC_tb/HEX1
add wave -noupdate -expand -group DE1_SoC /DE1_SoC_tb/HEX2
add wave -noupdate -expand -group DE1_SoC /DE1_SoC_tb/HEX3
add wave -noupdate -expand -group DE1_SoC /DE1_SoC_tb/HEX4
add wave -noupdate -expand -group DE1_SoC /DE1_SoC_tb/HEX5
add wave -noupdate -expand -group DE1_SoC /DE1_SoC_tb/KEY
add wave -noupdate -expand -group DE1_SoC /DE1_SoC_tb/LEDR
add wave -noupdate -expand -group DE1_SoC /DE1_SoC_tb/SW
add wave -noupdate -expand -group DE1_SoC /DE1_SoC_tb/VGA_B
add wave -noupdate -expand -group DE1_SoC /DE1_SoC_tb/VGA_BLANK_N
add wave -noupdate -expand -group DE1_SoC /DE1_SoC_tb/VGA_CLK
add wave -noupdate -expand -group DE1_SoC /DE1_SoC_tb/VGA_G
add wave -noupdate -expand -group DE1_SoC /DE1_SoC_tb/VGA_HS
add wave -noupdate -expand -group DE1_SoC /DE1_SoC_tb/VGA_R
add wave -noupdate -expand -group DE1_SoC /DE1_SoC_tb/VGA_SYNC_N
add wave -noupdate -expand -group DE1_SoC /DE1_SoC_tb/VGA_VS
add wave -noupdate -expand -group {blackjack game} /DE1_SoC_tb/dut/blackjack/clk
add wave -noupdate -expand -group {blackjack game} /DE1_SoC_tb/dut/blackjack/reset
add wave -noupdate -expand -group {blackjack game} /DE1_SoC_tb/dut/blackjack/p_stand
add wave -noupdate -expand -group {blackjack game} /DE1_SoC_tb/dut/blackjack/p_hit
add wave -noupdate -expand -group {blackjack game} /DE1_SoC_tb/dut/blackjack/start
add wave -noupdate -expand -group {blackjack game} /DE1_SoC_tb/dut/blackjack/p_score
add wave -noupdate -expand -group {blackjack game} /DE1_SoC_tb/dut/blackjack/d_score
add wave -noupdate -expand -group {blackjack game} /DE1_SoC_tb/dut/blackjack/winner
add wave -noupdate -expand -group {blackjack game} /DE1_SoC_tb/dut/blackjack/ready
add wave -noupdate -expand -group {blackjack game} /DE1_SoC_tb/dut/blackjack/done
add wave -noupdate -expand -group {blackjack game} /DE1_SoC_tb/dut/blackjack/done_shuffling
add wave -noupdate -expand -group {blackjack game} /DE1_SoC_tb/dut/blackjack/reveal_card
add wave -noupdate -expand -group {blackjack game} /DE1_SoC_tb/dut/blackjack/d_lt_17
add wave -noupdate -expand -group {blackjack game} /DE1_SoC_tb/dut/blackjack/p_lt_21
add wave -noupdate -expand -group {blackjack game} /DE1_SoC_tb/dut/blackjack/p_eq_21
add wave -noupdate -expand -group {blackjack game} /DE1_SoC_tb/dut/blackjack/load_regs
add wave -noupdate -expand -group {blackjack game} /DE1_SoC_tb/dut/blackjack/deal_player
add wave -noupdate -expand -group {blackjack game} /DE1_SoC_tb/dut/blackjack/deal_dealer
add wave -noupdate -expand -group {blackjack game} /DE1_SoC_tb/dut/blackjack/compute
add wave -noupdate -expand -group {blackjack game} /DE1_SoC_tb/dut/blackjack/shuffle
add wave -noupdate -expand -group lines /DE1_SoC_tb/dut/lines/clk
add wave -noupdate -expand -group lines /DE1_SoC_tb/dut/lines/reset
add wave -noupdate -expand -group lines /DE1_SoC_tb/dut/lines/x0
add wave -noupdate -expand -group lines /DE1_SoC_tb/dut/lines/y0
add wave -noupdate -expand -group lines /DE1_SoC_tb/dut/lines/x1
add wave -noupdate -expand -group lines /DE1_SoC_tb/dut/lines/y1
add wave -noupdate -expand -group lines /DE1_SoC_tb/dut/lines/x
add wave -noupdate -expand -group lines /DE1_SoC_tb/dut/lines/y
add wave -noupdate -expand -group lines /DE1_SoC_tb/dut/lines/done
add wave -noupdate -expand -group lines /DE1_SoC_tb/dut/lines/ready
add wave -noupdate -expand -group lines /DE1_SoC_tb/dut/lines/start
add wave -noupdate -expand -group lines /DE1_SoC_tb/dut/lines/is_steep
add wave -noupdate -expand -group lines /DE1_SoC_tb/dut/lines/x0_gt_x1
add wave -noupdate -expand -group lines /DE1_SoC_tb/dut/lines/xstart_eq_xend
add wave -noupdate -expand -group lines /DE1_SoC_tb/dut/lines/load_points
add wave -noupdate -expand -group lines /DE1_SoC_tb/dut/lines/flip_axes
add wave -noupdate -expand -group lines /DE1_SoC_tb/dut/lines/swap_points
add wave -noupdate -expand -group lines /DE1_SoC_tb/dut/lines/load_regs
add wave -noupdate -expand -group lines /DE1_SoC_tb/dut/lines/update
add wave -noupdate -expand -group lines /DE1_SoC_tb/dut/lines/draw
add wave -noupdate -group p_drawer /DE1_SoC_tb/dut/p_drawer/clk
add wave -noupdate -group p_drawer /DE1_SoC_tb/dut/p_drawer/reset
add wave -noupdate -group p_drawer /DE1_SoC_tb/dut/p_drawer/line_done
add wave -noupdate -group p_drawer /DE1_SoC_tb/dut/p_drawer/start
add wave -noupdate -group p_drawer /DE1_SoC_tb/dut/p_drawer/x0
add wave -noupdate -group p_drawer /DE1_SoC_tb/dut/p_drawer/y0
add wave -noupdate -group p_drawer /DE1_SoC_tb/dut/p_drawer/x1
add wave -noupdate -group p_drawer /DE1_SoC_tb/dut/p_drawer/y1
add wave -noupdate -group p_drawer /DE1_SoC_tb/dut/p_drawer/valid_card
add wave -noupdate -group p_drawer /DE1_SoC_tb/dut/p_drawer/line_index
add wave -noupdate -group p_drawer /DE1_SoC_tb/dut/p_drawer/card_index
add wave -noupdate -group p_drawer /DE1_SoC_tb/dut/p_drawer/border_index
add wave -noupdate -group p_drawer /DE1_SoC_tb/dut/p_drawer/card_done
add wave -noupdate -group p_drawer /DE1_SoC_tb/dut/p_drawer/border_done
add wave -noupdate -group p_drawer /DE1_SoC_tb/dut/p_drawer/x_base
add wave -noupdate -group p_drawer /DE1_SoC_tb/dut/p_drawer/y_base
add wave -noupdate -group p_drawer /DE1_SoC_tb/dut/p_drawer/state
add wave -noupdate -group p_drawer /DE1_SoC_tb/dut/p_drawer/x_char
add wave -noupdate -group p_drawer /DE1_SoC_tb/dut/p_drawer/y_char
add wave -noupdate -expand -group d_drawer /DE1_SoC_tb/dut/d_drawer/clk
add wave -noupdate -expand -group d_drawer /DE1_SoC_tb/dut/d_drawer/reset
add wave -noupdate -expand -group d_drawer /DE1_SoC_tb/dut/d_drawer/line_done
add wave -noupdate -expand -group d_drawer /DE1_SoC_tb/dut/d_drawer/start
add wave -noupdate -expand -group d_drawer /DE1_SoC_tb/dut/d_drawer/x0
add wave -noupdate -expand -group d_drawer /DE1_SoC_tb/dut/d_drawer/y0
add wave -noupdate -expand -group d_drawer /DE1_SoC_tb/dut/d_drawer/x1
add wave -noupdate -expand -group d_drawer /DE1_SoC_tb/dut/d_drawer/y1
add wave -noupdate -expand -group d_drawer /DE1_SoC_tb/dut/d_drawer/valid_card
add wave -noupdate -expand -group d_drawer /DE1_SoC_tb/dut/d_drawer/line_index
add wave -noupdate -expand -group d_drawer /DE1_SoC_tb/dut/d_drawer/card_index
add wave -noupdate -expand -group d_drawer /DE1_SoC_tb/dut/d_drawer/border_index
add wave -noupdate -expand -group d_drawer /DE1_SoC_tb/dut/d_drawer/card_done
add wave -noupdate -expand -group d_drawer /DE1_SoC_tb/dut/d_drawer/border_done
add wave -noupdate -expand -group d_drawer /DE1_SoC_tb/dut/d_drawer/x_base
add wave -noupdate -expand -group d_drawer /DE1_SoC_tb/dut/d_drawer/y_base
add wave -noupdate -expand -group d_drawer /DE1_SoC_tb/dut/d_drawer/state
add wave -noupdate -expand -group d_drawer /DE1_SoC_tb/dut/d_drawer/x_char
add wave -noupdate -expand -group d_drawer /DE1_SoC_tb/dut/d_drawer/y_char
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {7323 ps} 0}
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
WaveRestoreZoom {1202465902 ps} {1202468663 ps}
