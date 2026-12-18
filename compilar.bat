@echo off
rem Compila o compilador GYH e executa um programa .gyh (padrao: exemplos\L1.gyh)
set CP=lib\antlr-4.7.2-complete.jar
if not exist build mkdir build
javac -encoding UTF-8 -cp "%CP%" -d build src\*.java
if "%~1"=="" (java -Dstdout.encoding=UTF-8 -cp "%CP%;build" Main exemplos\L1.gyh) else (java -Dstdout.encoding=UTF-8 -cp "%CP%;build" Main %1)
