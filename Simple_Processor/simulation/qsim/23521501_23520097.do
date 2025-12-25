onerror {quit -f}
vlib work
vlog -work work 23521501_23520097.vo
vlog -work work 23521501_23520097.vt
vsim -novopt -c -t 1ps -L cycloneii_ver -L altera_ver -L altera_mf_ver -L 220model_ver -L sgate work.Reg_8bit_vlg_vec_tst
vcd file -direction 23521501_23520097.msim.vcd
vcd add -internal Reg_8bit_vlg_vec_tst/*
vcd add -internal Reg_8bit_vlg_vec_tst/i1/*
add wave /*
run -all
