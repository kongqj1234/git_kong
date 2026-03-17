cmd_drivers/console/built-in.o :=  /opt/csky-elfabiv2/bin/csky-abiv2-elf-ld -nostartfiles -nodefaultlibs -nostdlib -static   -r -o drivers/console/built-in.o drivers/console/uart_console.o 
