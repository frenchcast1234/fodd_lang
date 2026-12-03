#!/bin/bash

version="Beta"
cmd_name="./run.sh"

showHelp() {
    echo "Fodd programming language"
    echo "version $version"
    echo ""
    echo "commands:"
    echo "    Run a file"
    echo "    $cmd_name run <-b> <file.fd>"
    echo "        -b: build the binary before running"
    echo ""
    echo "    Build"
    echo "    $cmd_name build"
}
if [ -z "$1" ]; then
    gcc -std=c11 -O2 main.c src/*.c -o fodd_lang
    ./fodd_lang
elif [ "$1" = "run" ]; then
    if [ -z "$2" ]; then
        ./fodd_lang
    elif [ "$2" = "-b" ]; then # With build
        gcc -std=c11 -O2 main.c src/*.c -o fodd_lang
        if [ -z "$3" ]; then
            ./fodd_lang
        else
            ./fodd_lang "$3"
        fi
    else # Without build
        ./fodd_lang "$2"
    fi
elif [ "$1" = "repl" ]; then
    if [ "$2" = "-b" ]; then
        gcc -std=c11 -O2 main.c src/*.c -o fodd_lang
    fi
    ./fodd_lang
elif [ "$1" = "build" ]; then
    gcc -std=c11 -O2 main.c src/*.c -o fodd_lang
elif [ "$1" = "version" ]; then
    echo $version
elif [ "$1" = "help" ]; then
    showHelp
else 
    echo "Unknown command: $1"
    echo "Use '$cmd_name help' for more help."
fi