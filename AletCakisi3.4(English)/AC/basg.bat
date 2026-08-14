@echo off
chcp 65001
cls
call :stage1


:stage1
echo Hello There!Welcome To Alet Çakısı!
echo.
echo   --^>Continue 1
choice /c 1 /n /m ": "
 if errorlevel 1 cls & call :stage2
pause

:stage2
echo Thanks for installing Alet Çakısı!
echo.
echo   --^>Continue 1
choice /c 1 /n /m ": "
 if errorlevel 1 cls & call :stage3
pause

:stage3
echo This screen is the application's user guide.
echo.
echo   --^>Continue 1
choice /c 1 /n /m ": "
 if errorlevel 1 cls & call :stage4
pause

:stage4
echo Our app has 6 sections
echo.
echo   --^>Continue 1
choice /c 1 /n /m ": "
 if errorlevel 1 cls & call :stagep
pause

:stagep
echo İm here to explain the all 6!
echo.
echo   --^>Continue 1
choice /c 1 /n /m ": "
 if errorlevel 1 cls & call :stageasd
pause

:stageasd
echo --^>Adding aplications
echo.
echo.
echo.
echo   --^>Continue 1
choice /c 1 /n /m ": "
 if errorlevel 1 cls & call :stage6
pause

:stage6
echo --^>Adding aplications
echo.
echo Now you can add your favourite applications to Alet Çakısı and launch them!
echo.
echo   --^>Continue 1
choice /c 1 /n /m ": "
 if errorlevel 1 cls & call :stage7
pause

:stage7
echo --^>Adding aplications
echo.
echo Follow the path "Settings ^> Add/Remove Applications".Here you can select the category your application should be in.The rest is easy!
echo.
echo   --^>Continue 1
choice /c 1 /n /m ": "
 if errorlevel 1 cls & call :stage8
pause

:stage8
echo --^>Removing aplications
echo.
echo.
echo.
echo   --^>Continue 1
choice /c 1 /n /m ": "
 if errorlevel 1 cls & call :stage9
pause

:stage9
echo --^>Removing aplications
echo.
echo You can follow the "Settings ^> Add/Remove Applications ^> Remove Applications" to simply remove the applications you added from Alet Çakısı.
echo.
echo   --^>Continue 1
choice /c 1 /n /m ": "
 if errorlevel 1 cls & call :stage13
pause

:stage13
echo --^>File Tools
echo.
echo.
echo.
echo   --^>Continue 1
choice /c 1 /n /m ": "
 if errorlevel 1 cls & call :stage14
pause

:stage14
echo --^>File Tools
echo.
echo You can clean the "Temp,Prefetch" folders with just 1 click to boost performance!
echo.
echo   --^>Continue 1
choice /c 1 /n /m ": "
 if errorlevel 1 cls & call :stage15
pause

:stage15
echo --^>File Tools
echo.
echo You can open Alet Çakısı' file location too!
echo.
echo   --^>Continue 1
choice /c 1 /n /m ": "
 if errorlevel 1 cls & call :stage16
pause

:stage16
echo --^>Power Options
echo.
echo.
echo.
echo   --^>Continue 1
choice /c 1 /n /m ": "
 if errorlevel 1 cls & call :stage17
pause

:stage17
echo --^>Power Options
echo.
echo You can shutdown and restart your device from here.
echo.
echo   --^>Continue 1
choice /c 1 /n /m ": "
 if errorlevel 1 cls & call :stage18
pause

:stage18
echo --^>Settings
echo.
echo.
echo.
echo   --^>Continue 1
choice /c 1 /n /m ": "
 if errorlevel 1 cls & call :stage19
pause

:stage19
echo --^>Settings
echo.
echo You can customize your experience!
echo.
echo   --^>Continue 1
choice /c 1 /n /m ": "
 if errorlevel 1 cls & call :stage20
pause

:stage20
echo --^>Weather Report
echo.
echo.
echo.
echo   --^>Continue 1
choice /c 1 /n /m ": "
 if errorlevel 1 cls & call :stage21
pause

:stage21
echo --^>Weather Report
echo.
echo Weather Report but much cooler!
echo.
echo   --^>Continue 1
choice /c 1 /n /m ": "
 if errorlevel 1 cls & call :stage22
pause

:stage22
echo --^>Task Manager
echo.
echo.
echo.
echo   --^>Continue 1
choice /c 1 /n /m ": "
 if errorlevel 1 cls & call :stage23
pause

:stage23
echo --^>Task Manager
echo.
echo Task Manager but much cooler!
echo.
echo   --^>Continue 1
choice /c 1 /n /m ": "
 if errorlevel 1 cls & call :stage24
pause

:stage24
echo Thats it!Alet Çakısı will start after this window!
echo.
echo   --^>Continue 1
echo 0 > basg.txt
choice /c 1 /n /m ": "
 if errorlevel 1 cls & call "C:\AC\anakod.bat"
pause