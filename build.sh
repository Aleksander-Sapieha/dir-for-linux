mkdir -p build
g++ -c src/dos-dir.cpp -o build/DIR.o -std=c++26
g++ build/DIR.o -o build/dos-dir -std=c++26
mkdir -p .dump
objdump -D build/DIR.o > .dump/DIR.cpp-decompiled
objdump -S build/DIR.o > .dump/DIR.cpp-source
objdump -t build/DIR.o > .dump/DIR.cpp-symbol
objdump -h build/DIR.o > .dump/DIR.cpp-header
objdump -r build/DIR.o > .dump/DIR.cpp-relocs
objdump -s build/DIR.o > .dump/DIR.cpp-contents
objdump -x build/DIR.o > .dump/DIR.cpp-allh