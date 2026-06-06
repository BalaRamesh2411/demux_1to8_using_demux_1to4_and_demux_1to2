vlib work
vlog demux_1to8_tb.v
vsim -voptargs="+acc" work.tb
add wave -r *
run -all
