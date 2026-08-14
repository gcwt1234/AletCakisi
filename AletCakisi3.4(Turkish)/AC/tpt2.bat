@echo off
set /p renkler=<renk.txt
color %renkler%
del /q "C:\Users\%USERNAME%\AppData\Local\Temp\*.*" 
del /q "C:\Windows\Temp\*.*" 
del /q "C:\Windows\Prefetch\*.*" 
cls 
echo    Islem Tamamlandi
echo  1 Programa Geri Don
echo  C Kapat
echo.
choice /c 1c /n /m "Seciminiz: "
 if errorlevel 2 cls & exit
  if errorlevel 1 cls & call "C:\AC\anakod.bat"
pause