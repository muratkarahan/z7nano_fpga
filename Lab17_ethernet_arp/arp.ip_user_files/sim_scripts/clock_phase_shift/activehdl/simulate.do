onbreak {quit -force}
onerror {quit -force}

asim +access +r +m+clk_phase_shift -L xpm -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.clk_phase_shift xil_defaultlib.glbl

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure

do {clk_phase_shift.udo}

run -all

endsim

quit -force
