@echo off
rem Start World Pulse: it waits and delivers the brief at the scheduled time every day.
cd /d "%~dp0"
.venv\Scripts\python.exe -m pulse start %*
