#!/usr/bin/env bash
# Compila o compilador GYH e executa um programa .gyh (padrão: exemplos/L1.gyh)
set -e
CP="lib/antlr-4.7.2-complete.jar"
mkdir -p build
javac -encoding UTF-8 -cp "$CP" -d build src/*.java
java -Dstdout.encoding=UTF-8 -cp "$CP:build" Main "${1:-exemplos/L1.gyh}"
