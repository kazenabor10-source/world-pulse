@echo off
rem Fire one morning brief right now.  Add --no-voice to skip speech.
cd /d "%~dp0"
.venv\Scripts\python.exe -m pulse brief %*
