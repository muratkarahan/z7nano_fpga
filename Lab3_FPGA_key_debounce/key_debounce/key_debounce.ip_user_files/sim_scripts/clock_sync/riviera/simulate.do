onbreak {quit -force}
onerror {quit -force}

asim -t 1ps +access +r +m+clock_sync -L xil_defaultlib -L xpm -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.clock_sync xil_defaultlib.glbl

do {wave.do}

view wave
view structure

do {clock_sync.udo}

run -all

endsim

quit -force
