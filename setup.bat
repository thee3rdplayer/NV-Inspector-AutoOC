@echo off
REM ========================================
REM NVIDIA Inspector Auto OC Setup Script
REM ========================================

SET NVI_PATH=C:\Programs\NV\Inspector
SET TASK_XML=ApplyOC.xml

REM Check if NVIDIA Inspector exists
IF NOT EXIST "%NVI_PATH%\nvidiaInspector.exe" (
    ECHO ERROR: NVIDIA Inspector not found in "%NVI_PATH%".
    ECHO Please install it there or edit this script to match your path.
    PAUSE
    EXIT /B 1
)

REM Copy apply-oc.bat and XML to target folder
COPY apply-oc.bat "%NVI_PATH%\apply-oc.bat" /Y
COPY "%TASK_XML%" "%NVI_PATH%\%TASK_XML%" /Y

REM Import Task Scheduler XML
SCHTASKS /Delete /TN "ApplyOC" /F >NUL 2>&1
SCHTASKS /Create /XML "%NVI_PATH%\%TASK_XML%" /TN "ApplyOC"

ECHO.
ECHO Setup complete! The auto-OC task is now imported.
ECHO On next logon, your GPU offsets will apply automatically.
PAUSE
