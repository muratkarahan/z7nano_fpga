onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib clk_phase_shift_opt

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {clk_phase_shift.udo}

run -all

quit -force
