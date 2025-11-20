@echo off
REM ========================================
REM NVIDIA Inspector Auto OC Script
REM ========================================
REM This script applies overclock offsets to GPU 0:
REM +135 MHz core, +526 MHz memory, -106.250 mV
REM Comments are safe to add for documentation purposes

"C:\Programs\NV\Inspector\nvidiaInspector.exe" ^
 -setBaseClockOffset:0,0,135 ^
 -setMemoryClockOffset:0,0,526 ^
 -setVoltageOffset:0,0,-106250 ^
 -forcePState:0,2

REM NVIDIA Inspector Auto OC complete
