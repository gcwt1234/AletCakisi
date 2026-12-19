@echo off
:bas
set /p renk=<renk.txt
color %renk%
echo %time%
timeout /t 1 >nul
cls
goto :bas