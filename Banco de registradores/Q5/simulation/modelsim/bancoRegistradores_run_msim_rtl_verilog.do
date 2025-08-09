transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -vlog01compat -work work +incdir+C:/Users/sophi/OneDrive/√Årea\ de\ Trabalho/PRATICA3FINAL/Q5 {C:/Users/sophi/OneDrive/¡rea de Trabalho/PRATICA3FINAL/Q5/bancoRegistradores.v}

