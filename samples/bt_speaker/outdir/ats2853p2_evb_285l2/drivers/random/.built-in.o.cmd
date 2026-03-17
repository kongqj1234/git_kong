cmd_drivers/random/built-in.o :=  /opt/csky-elfabiv2/bin/csky-abiv2-elf-ld -nostartfiles -nodefaultlibs -nostdlib -static   -r -o drivers/random/built-in.o drivers/random/rand32_timer.o 
