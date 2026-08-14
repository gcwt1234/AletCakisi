@echo off
cls
set /p renkler=<renk.txt
color %renkler%
echo Temp Predetch Temizleme Islemini Onaylamak Icin 1, Reddetmek Icin C'yı tuslayınız.
echo Onayladıktan sonra önünüze gelen ^( Y/N ^) sorularına "y" karakterini yazıp "Enter"'e basın. 
choice /c 1c /n /m "Seciminiz: "
 if errorlevel 2 cls & call "C:\AC\anakod.bat"
  if errorlevel 1 cls & call "C:\AC\tpt2.bat"
pause
