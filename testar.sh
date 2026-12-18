#!/usr/bin/env bash
# Roda todos os programas de exemplos/ e mostra o relatório por fase
set -e
CP="lib/antlr-4.7.2-complete.jar"
mkdir -p build
javac -encoding UTF-8 -cp "$CP" -d build src/*.java
java -Dstdout.encoding=UTF-8 -cp "$CP:build" TestadorGyhLang
