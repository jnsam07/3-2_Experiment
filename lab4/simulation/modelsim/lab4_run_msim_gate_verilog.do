transcript on
if {[file exists gate_work]} {
	vdel -lib gate_work -all
}
vlib gate_work
vmap work gate_work

vlog -vlog01compat -work work +incdir+. {lab4.vo}

vlog -sv -work work +incdir+C:/Users/dongl/Documents/GitHub/6th_semester/Advanced_Electronic_Engineering_Lab/20192527-LDK-QUARTUS/lab4 {C:/Users/dongl/Documents/GitHub/6th_semester/Advanced_Electronic_Engineering_Lab/20192527-LDK-QUARTUS/lab4/lab4_tb.sv}

vsim -t 1ps -L altera_ver -L altera_lnsim_ver -L cyclonev_ver -L lpm_ver -L sgate_ver -L cyclonev_hssi_ver -L altera_mf_ver -L cyclonev_pcie_hip_ver -L gate_work -L work -voptargs="+acc"  lab4_tb

add wave *
view structure
view signals
run 200 ns
