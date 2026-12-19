@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion
set /p vers=<vers.txt
set /p renkler=<renk.txt
set /p baslika=<tarih.txt
set /p bsa=<bsa.txt

color %renkler%

if /I %baslika% EQU 1 (
    title %date%
)

if /I %baslika% EQU 2 (
    title Alet Cakisi v%vers%
)

cd /d "C:\AC"
goto :bas
:bas
set "dosya=oyunlauncher"
set "keys=123456789ZXVBNMASDFGHJKLQWERTYUIOP"

:: Load apps and URLs
set total=0

for %%F in ("%dosya%\*.lnk") do (
    set /a total+=1
    set "app!total!=%%~fF"
    set "name!total!=%%~nF"
)

for %%F in ("%dosya%\*.url") do (
    set /a total+=1
    set "app!total!=%%~fF"
    set "name!total!=%%~nF"
)

for %%F in ("%dosya%\*.exe") do (
    set /a total+=1
    set "app!total!=%%~fF"
    set "name!total!=%%~nF"
)

for %%F in ("%dosya%\*.jar") do (
    set /a total+=1
    set "app!total!=%%~fF"
    set "name!total!=%%~nF"
)

cls
echo Oyun Launcher Kaldırma
echo.

for /L %%A in (1,1,%total%) do (
    set /a index=%%A-1
    call set "key=%%keys:~!index!,1%%"

    echo !key!. !name%%A!
    set "keynum_!key!=%%A"
)

echo.
echo C. Geri
echo.

choice /c 123456789ZXVBNMASDFGHJKLQWERTYUIOPC /n /m "Seciminiz: "
if /I "!selectedkey!"=="C" call GERI

set /a charindex=%ERRORLEVEL%-1

call set "selectedkey=%%keys:~%charindex%,1%%"


:: C button



:: Open selected app
call set "appnumber=%%keynum_!selectedkey!%%"

if defined appnumber (
del "!app%appnumber%!"
call :bas

    REM start "" "!app%appnumber%!"
)




:GERI
cd "C:\AC"
call "anakod.bat"


