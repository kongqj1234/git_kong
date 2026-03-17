cmd_kernel/built-in.o :=  /opt/csky-elfabiv2/bin/csky-abiv2-elf-ld -nostartfiles -nodefaultlibs -nostdlib -static   -r -o kernel/built-in.o kernel/version.o 
