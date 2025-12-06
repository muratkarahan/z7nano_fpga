onbreak {quit -f}
onerror {quit -f}

vsim -voptargs="+acc" -t 1ps -L xil_defaultlib -L unisims_ver -L unimacro_ver -L secureip -L xpm -lib xil_defaultlib xil_defaultlib.clock_sync xil_defaultlib.glbl

do {wave.do}

view wave
view structure
view signals

do {clock_sync.udo}

run -all

quit -force
