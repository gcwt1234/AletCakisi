@echo off
chcp 65001
if exist "C:\AC" (  
goto :onay
) else (
goto :copy
)


:onay
echo.
echo.
echo  Programın Dosyaları Hala Cihazda Bulunuyor.
echo.
echo   1 Eski dosyaları temizle ve kur
echo   C Çık
choice /c 1c /n /m "Seciminiz: "
 if errorlevel 2 (
 cls
 exit
 )
 if errorlevel 1 (
 cls 
 goto :clean 
 )
 
 :copy
xcopy "%~dp0AC" "C:\AC" /E /I /Y >nul 2>&1
copy "%~dp0AC.lnk" "C:\Users\%USERNAME%\Desktop\"  >nul 2>&1
copy "%~dp0AC.lnk" "C:\Users\%USERNAME%\OneDrive\Desktop\"  >nul 2>&1
echo Kurulum Tamamlandı!
echo                     exit status ^[ NORMAL ^]
pause
exit


:clean
rd /s /q "C:\AC" >nul 2>&1
xcopy "%~dp0AC" "C:\AC" /E /I /Y >nul 2>&1
copy "%~dp0AC.lnk" "C:\Users\%USERNAME%\Desktop\"  >nul 2>&1
copy "%~dp0AC.lnk" "C:\Users\%USERNAME%\OneDrive\Desktop\"  >nul 2>&1
echo Kurulum Tamamlandı!
echo                     exit status ^[ CLEAN ^]
pause
exit

