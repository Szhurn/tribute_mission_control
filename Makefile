# MISSION CONTROL BUILD FILE
#   make        build whatever has changed
#   make run    build, then start the terminal
#   make clean  delete the compiled programs

all: build/orbital.exe build/budget.exe build/terminal.exe

build/orbital.exe: fortran/orbital.f | build
	gfortran -Wall -std=legacy fortran/orbital.f -o build/orbital

build/budget.exe: cobol/budget.cob | build
	cobc -x -std=cobol85 cobol/budget.cob -o build/budget

build/terminal.exe: basic/terminal.bas | build
	fbc64 -lang qb basic/terminal.bas -x build/terminal.exe

build:
	mkdir -p build

run: all
	./build/terminal.exe

clean:
	rm -f build/*.exe

.PHONY: all run clean
