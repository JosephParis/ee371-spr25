onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group dut /game_tb/clk
add wave -noupdate -expand -group dut /game_tb/d_hand
add wave -noupdate -expand -group dut /game_tb/d_score
add wave -noupdate -expand -group dut /game_tb/done
add wave -noupdate -expand -group dut /game_tb/p_hand
add wave -noupdate -expand -group dut /game_tb/p_hit
add wave -noupdate -expand -group dut /game_tb/p_score
add wave -noupdate -expand -group dut /game_tb/p_stand
add wave -noupdate -expand -group dut /game_tb/ready
add wave -noupdate -expand -group dut /game_tb/reset
add wave -noupdate -expand -group dut /game_tb/winner
add wave -noupdate -group ctrl /game_tb/dut/ctrl/clk
add wave -noupdate -group ctrl /game_tb/dut/ctrl/compute
add wave -noupdate -group ctrl /game_tb/dut/ctrl/d_lt_17
add wave -noupdate -group ctrl /game_tb/dut/ctrl/deal_dealer
add wave -noupdate -group ctrl /game_tb/dut/ctrl/deal_player
add wave -noupdate -group ctrl /game_tb/dut/ctrl/done
add wave -noupdate -group ctrl /game_tb/dut/ctrl/done_shuffling
add wave -noupdate -group ctrl /game_tb/dut/ctrl/load_regs
add wave -noupdate -group ctrl /game_tb/dut/ctrl/ns
add wave -noupdate -group ctrl /game_tb/dut/ctrl/p_eq_21
add wave -noupdate -group ctrl /game_tb/dut/ctrl/p_hit
add wave -noupdate -group ctrl /game_tb/dut/ctrl/p_lt_21
add wave -noupdate -group ctrl /game_tb/dut/ctrl/p_stand
add wave -noupdate -group ctrl /game_tb/dut/ctrl/ps
add wave -noupdate -group ctrl /game_tb/dut/ctrl/ready
add wave -noupdate -group ctrl /game_tb/dut/ctrl/reset
add wave -noupdate -group ctrl /game_tb/dut/ctrl/shuffle
add wave -noupdate -group ctrl /game_tb/dut/ctrl/start
add wave -noupdate -group data /game_tb/dut/data/clk
add wave -noupdate -group data /game_tb/dut/data/compute
add wave -noupdate -group data /game_tb/dut/data/d_hand
add wave -noupdate -group data /game_tb/dut/data/d_lt_17
add wave -noupdate -group data /game_tb/dut/data/d_num_cards
add wave -noupdate -group data /game_tb/dut/data/d_score
add wave -noupdate -group data /game_tb/dut/data/deal_dealer
add wave -noupdate -group data /game_tb/dut/data/deal_player
add wave -noupdate -group data /game_tb/dut/data/deck
add wave -noupdate -group data /game_tb/dut/data/decr_i
add wave -noupdate -group data /game_tb/dut/data/done_shuffling
add wave -noupdate -group data /game_tb/dut/data/i_eq_0
add wave -noupdate -group data /game_tb/dut/data/init_deck
add wave -noupdate -group data /game_tb/dut/data/init_i
add wave -noupdate -group data /game_tb/dut/data/k_eq_52
add wave -noupdate -group data /game_tb/dut/data/load_a
add wave -noupdate -group data /game_tb/dut/data/load_b
add wave -noupdate -group data /game_tb/dut/data/load_regs
add wave -noupdate -group data /game_tb/dut/data/p_eq_21
add wave -noupdate -group data /game_tb/dut/data/p_hand
add wave -noupdate -group data /game_tb/dut/data/p_lt_21
add wave -noupdate -group data /game_tb/dut/data/p_num_cards
add wave -noupdate -group data /game_tb/dut/data/p_score
add wave -noupdate -group data /game_tb/dut/data/randomize
add wave -noupdate -group data /game_tb/dut/data/ready
add wave -noupdate -group data /game_tb/dut/data/reset
add wave -noupdate -group data /game_tb/dut/data/shuffle
add wave -noupdate -group data /game_tb/dut/data/store_a
add wave -noupdate -group data /game_tb/dut/data/store_b
add wave -noupdate -group data /game_tb/dut/data/winner
add wave -noupdate -expand -group score1 /game_tb/dut/data/score_keeper_p/ace_count
add wave -noupdate -expand -group score1 /game_tb/dut/data/score_keeper_p/card0
add wave -noupdate -expand -group score1 /game_tb/dut/data/score_keeper_p/card1
add wave -noupdate -expand -group score1 /game_tb/dut/data/score_keeper_p/card2
add wave -noupdate -expand -group score1 /game_tb/dut/data/score_keeper_p/card3
add wave -noupdate -expand -group score1 /game_tb/dut/data/score_keeper_p/card4
add wave -noupdate -expand -group score1 /game_tb/dut/data/score_keeper_p/raw_total
add wave -noupdate -expand -group score1 /game_tb/dut/data/score_keeper_p/total_score
add wave -noupdate -expand -group score1 /game_tb/dut/data/score_keeper_p/val0
add wave -noupdate -expand -group score1 /game_tb/dut/data/score_keeper_p/val1
add wave -noupdate -expand -group score1 /game_tb/dut/data/score_keeper_p/val2
add wave -noupdate -expand -group score1 /game_tb/dut/data/score_keeper_p/val3
add wave -noupdate -expand -group score1 /game_tb/dut/data/score_keeper_p/val4
add wave -noupdate -expand -group score2 /game_tb/dut/data/score_keeper_d/ace_count
add wave -noupdate -expand -group score2 /game_tb/dut/data/score_keeper_d/card0
add wave -noupdate -expand -group score2 /game_tb/dut/data/score_keeper_d/card1
add wave -noupdate -expand -group score2 /game_tb/dut/data/score_keeper_d/card2
add wave -noupdate -expand -group score2 /game_tb/dut/data/score_keeper_d/card3
add wave -noupdate -expand -group score2 /game_tb/dut/data/score_keeper_d/card4
add wave -noupdate -expand -group score2 /game_tb/dut/data/score_keeper_d/raw_total
add wave -noupdate -expand -group score2 /game_tb/dut/data/score_keeper_d/total_score
add wave -noupdate -expand -group score2 /game_tb/dut/data/score_keeper_d/val0
add wave -noupdate -expand -group score2 /game_tb/dut/data/score_keeper_d/val1
add wave -noupdate -expand -group score2 /game_tb/dut/data/score_keeper_d/val2
add wave -noupdate -expand -group score2 /game_tb/dut/data/score_keeper_d/val3
add wave -noupdate -expand -group score2 /game_tb/dut/data/score_keeper_d/val4
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {29543623 ps} 0}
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
WaveRestoreZoom {29543623 ps} {64274972 ps}
