@echo off
cls
set /p renkler=<renk.txt
color %renkler%
echo 1 Start 
echo C Back
choice /c 1c /n /m ": "
 if errorlevel 2 cls & call "C:\AC\anakod.bat"
  if errorlevel 1 cls & call "C:\AC\tpt2.bat"
pause
