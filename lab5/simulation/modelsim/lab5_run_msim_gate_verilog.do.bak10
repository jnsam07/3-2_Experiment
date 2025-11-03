transcript on
if {[file exists gate_work]} {
	vdel -lib gate_work -all
}
vlib gate_work
vmap work gate_work

vlog -vlog01compat -work work +incdir+. {lab5.vo}

vlog -vlog01compat -work work +incdir+C:/Users/dongl/Documents/GitHub/6th_semester/Advanced_Electronic_Engineering_Lab/20192527-LDK-QUARTUS/lab5 {C:/Users/dongl/Documents/GitHub/6th_semester/Advanced_Electronic_Engineering_Lab/20192527-LDK-QUARTUS/lab5/lab5_tb.v}

vsim -t 1ps -L altera_ver -L altera_lnsim_ver -L cyclonev_ver -L lpm_ver -L sgate_ver -L cyclonev_hssi_ver -L altera_mf_ver -L cyclonev_pcie_hip_ver -L gate_work -L work -voptargs="+acc"  lab5_tb

add wave *
view structure
view signals
run -all
