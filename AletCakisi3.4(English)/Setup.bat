@echo off
if exist "C:\AC" (  
goto :onay
) else (
goto :copy
)


:onay
echo.
echo.
echo   The files of the program already exist.
echo.
echo   1 Clean the old files and setup
echo   C Exit
choice /c 1c /n /m "Choose: "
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
echo Setup Complete!
echo                     exit status ^[ NORMAL ^]
pause
exit


:clean
rd /s /q "C:\AC" >nul 2>&1
xcopy "%~dp0AC" "C:\AC" /E /I /Y >nul 2>&1
copy "%~dp0AC.lnk" "C:\Users\%USERNAME%\Desktop\"  >nul 2>&1
copy "%~dp0AC.lnk" "C:\Users\%USERNAME%\OneDrive\Desktop\"  >nul 2>&1
echo Setup Complete!
echo                     exit status ^[ CLEAN ^]
pause
exit

