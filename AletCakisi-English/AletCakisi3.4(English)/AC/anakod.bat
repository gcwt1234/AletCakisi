@echo off
chcp 65001
:baslangic
chcp 65001
set /p renkler=<renk.txt
set /p baslika=<tarih.txt
set /p bsa=<bsa.txt
set /p basg=<basg.txt
set /p vers=<vers.txt
color %renkler%
if /I %baslika% EQU 1 (
title %date%
)
if /I %baslika% EQU 2 (
title Alet Cakisi v%vers%
)
if /I %basg% EQU 1 (
cls & call "basg.bat"
pause
)
cd "C\AC"
 cls 
 call :baslik
 pause 
:baslik  
if /I %bsa% EQU 1 (
call :bas1
)
if /I %bsa% EQU 2 (
call :bas2
)
if /I %bsa% EQU 3 (
call :bas3
)
if /I %bsa% EQU 4 (
call :bas4
)
if /I %bsa% EQU 5 (
call :bas5
)
if /I %bsa% EQU 6 (
call :bas6
)
if /I %bsa% EQU 7 (
call :bas7
)
if /I %bsa% EQU 0 (
call :bas0
)
call :koda
pause
:koda
 echo       1 Games
 echo       2 Apps
 echo       3 Launchers
 echo       4 File Tools
 echo       5 Power Options
 echo       6 Settings
 echo       7 Task Manager
 echo       X Weather Report
 echo       C Exit
 echo.
choice /c 1234567xcpğ /n /m "Choose: "
 if errorlevel 11 cls & call :sys
 if errorlevel 10 cls & call :yapi
 if errorlevel 9 exit 
 if errorlevel 8 cls & call :hava
 if errorlevel 7 cls & call :gy 
 if errorlevel 6 cls & call :ayar
 if errorlevel 5 cls & call :guc
 if errorlevel 4 cls & call :dosya 
 if errorlevel 3 cls & call :oyunl
 if errorlevel 2 cls & call :uyg
 if errorlevel 1 cls & call :oyun
 pause
 
 
 :oyun
  call "C:\AC\games.bat"

 
 
 
 :uyg
 call "C:\AC\apps.bat"

 
 
 :oyunl
 call "C:\AC\oyunl.bat"

 
 :yapi
 echo Credits
 echo.
 echo   Alet Cakisi v%vers% -Made by F.E.P.
 echo.
 echo   C Exit 
 choice /c c /n /m ": "
 if errorlevel 1 cls & call :baslangic
 pause
 
:dosya
 echo File Tools
 echo. 
 echo   1 Temp Prefetch Cleaner
 echo   2 Open the file location of Alet Çakısı 
 echo   C Back
 echo.
 choice /c 12c /n /m ": "
if errorlevel 3 cls & call :baslangic
if errorlevel 2 cd "C:\AC" & start ac.lnk & cls & call :baslangic
if errorlevel 1 cls & call :tpt
 pause
 :guc
 echo Power Options
 echo. 
 echo   1 Shutdown 
 echo   2 Restart
 echo   C Back
 echo.
 choice /c 12c /n /m ": "
 if errorlevel 3 cls & call :baslangic
if errorlevel 2 cls & shutdown /r /t 0
if errorlevel 1 cls & shutdown /s /t 0
 pause
 
 :hava
cls
curl wttr.in

echo.
echo.
echo    C Back
echo.
choice /c c /n /m ": "
if errorlevel 1 cls & call :baslangic

 
:ayar
echo Settings
 echo. 
 echo   1 Text colors
 echo   2 Time options
 echo   3 Title
 echo   4 Add/Remove aplications
 echo   C Back
 echo.
choice /c 1234c /n /m ": "
if errorlevel 5 cls & call :baslangic
if errorlevel 4 cls & call :apps
if errorlevel 3 cls & call :bsaa
if errorlevel 2 cls & call :zmn
if errorlevel 1 cls & call :renk
 pause
 
 :gy
 cls
 tasklist
 echo.
 echo Task completed.
echo     Continue 1
 choice /c 1 /n /m ": "
 if errorlevel 1 cls & call :baslangic

:renk
echo Settings > Text colors
 echo. 
 echo   1 Dark colors
 echo   2 Light colors
 echo   C Back
 echo.
choice /c 12c /n /m ": "
 if errorlevel 3 cls & call :ayar
if errorlevel 2 cls & call :arenk
if errorlevel 1 cls & call :krenk
:krenk
echo Settings > Text colors > Dark Colors
 echo. 
 echo   1 Blue
 echo   2 Green
 echo   3 Aqua 
 echo   4 Red
 echo   5 Purple
 echo   6 Yellow
 echo   7 White
 echo   8 Gray
 echo   C Back
 echo.
choice /c 12345678c /n /m ": "

if errorlevel 9 (
 cls
 call :renk
)

if errorlevel 8 (
 cls
 echo 8 > renk.txt
 call :baslangic
)

if errorlevel 7 (
 cls
 echo 7 > renk.txt
 call :baslangic
)

if errorlevel 6 (
 cls
 echo 6 > renk.txt
 call :baslangic
)

if errorlevel 5 (
 cls
 echo 5 > renk.txt
 call :baslangic
)

if errorlevel 4 (
 cls
 echo 4 > renk.txt
 call :baslangic
)

if errorlevel 3 (
 cls
 echo 3 > renk.txt
 call :baslangic
)

if errorlevel 2 (
 cls
 echo 2 > renk.txt
 call :baslangic
)

if errorlevel 1 (
 cls
 echo 1 > renk.txt
 call :baslangic
)
:arenk
echo Settings > Text colors > Light colors
 echo. 
 echo   1 Blue
 echo   2 Green
 echo   3 Aqua 
 echo   4 Red
 echo   5 Purple
 echo   6 Yellow
 echo   7 White
 echo   C Back
 echo.
choice /c 1234567c /n /m ": "

if errorlevel 8 (
 cls
 call :renk
)

if errorlevel 7 (
 cls
 echo f > renk.txt
 call :baslangic
)

if errorlevel 6 (
 cls
 echo e > renk.txt
 call :baslangic
)

if errorlevel 5 (
 cls
 echo d > renk.txt
 call :baslangic
)

if errorlevel 4 (
 cls
 echo c > renk.txt
 call :baslangic
)

if errorlevel 3 (
 cls
 echo b > renk.txt
 call :baslangic
)

if errorlevel 2 (
 cls
 echo a > renk.txt
 call :baslangic
)

if errorlevel 1 (
 cls
 echo 9 > renk.txt
 call :baslangic
)

pause
:zmn
echo Settings ^> ^Time Options
 echo. 
 echo   1 Date
 echo   C Back
 echo.
 choice /c 1c /n /m ": "
 if errorlevel 2 cls & call :ayar
 if errorlevel 1 cls & call :tarih
 pause
 
 :tarih
 echo Settings ^> ^Time Options ^> ^Date
 echo. 
 echo   1 Display date as the window title
 echo   2 Dont display date as the window title
 echo   C Back
 echo.
 choice /c 12c /n /m ": "
if errorlevel 3 cls & call :zmn

if errorlevel 2 (
 cls
 echo 2 > tarih.txt
 call :baslangic
)

if errorlevel 1 (
 cls
 echo 1 > tarih.txt
 call :baslangic
)
 pause


:sys
 cls
 systeminfo
 echo.
 echo Task completed.
echo    Continue 1
 choice /c 1 /n /m ": "
 if errorlevel 1 cls & call :baslangic
 
 :bsaa
 echo Settings ^> ^Title
 echo. 
 echo   1 Classic
 echo   2 3D-ASCII
 echo   3 ANSI SHADOW
 echo   4 BLOODY
 echo   5 ELECTRONİC
 echo   6 ELİTE
 echo   7 THİS
 echo   8 Custom --^>Now you can put your own ascii art and set it as the title!.
 echo   C Back
 echo.
choice /c 12345678c /n /m ": "

if errorlevel 9 (
 cls
 call :ayar
)

if errorlevel 8 (
 cls
 call :basc
)

if errorlevel 7 (
 cls
 echo 7 > bsa.txt
 call :baslangic
)

if errorlevel 6 (
 cls
 echo 6 > bsa.txt
 call :baslangic
)

if errorlevel 5 (
 cls
 echo 5 > bsa.txt
 call :baslangic
)

if errorlevel 4 (
 cls
 echo 4 > bsa.txt
 call :baslangic
)

if errorlevel 3 (
 cls
 echo 3 > bsa.txt
 call :baslangic
)

if errorlevel 2 (
 cls
 echo 2 > bsa.txt
 call :baslangic
)

if errorlevel 1 (
 cls
 echo 1 > bsa.txt
 call :baslangic
)

pause
  :bas1
 echo.
 echo.                                                                                                                            
 echo    ▄▄     ▄▄▄▄                                       ▄▄▄▄             ▄▄                                               
 echo   ████    ▀▀██                  ██                 ██▀▀▀▀█            ██                                               
 echo   ████      ██       ▄████▄   ███████             ██▀        ▄█████▄  ██ ▄██▀    ████     ▄▄█████▄   ████              
 echo  ██  ██     ██      ██▄▄▄▄██    ██                ██         ▀ ▄▄▄██  ██▄██        ██     ██▄▄▄▄ ▀     ██              
 echo  ██████     ██      ██▀▀▀▀▀▀    ██                ██▄       ▄██▀▀▀██  ██▀██▄       ██      ▀▀▀▀██▄     ██              
 echo ▄██  ██▄    ██▄▄▄   ▀██▄▄▄▄█    ██▄▄▄              ██▄▄▄▄█  ██▄▄▄███  ██  ▀█▄   ▄▄▄██▄▄▄  █▄▄▄▄▄██  ▄▄▄██▄▄▄           
 echo ▀▀    ▀▀     ▀▀▀▀     ▀▀▀▀▀      ▀▀▀▀                ▀█▀▀    ▀▀▀▀ ▀▀  ▀▀   ▀▀▀  ▀▀▀▀▀▀▀▀   ▀▀▀▀▀▀   ▀▀▀▀▀▀▀▀   v%vers%       
 echo                                                     ▄▄█                                                                                                                                                                                      
 echo.
 echo.
 echo.
  call :koda
  
  
  
  :bas2
 echo       ________  ___       _______  _________           ________  ________  ___  __    ___  ________  ___     
 echo      ^|\   __  \^|\  \     ^|\  ___ \^|\___   ___\        ^|\   ____\^|\   __  \^|\  \^|\  \ ^|\  \^|\   ____\^|\  \    
 echo      \ \  \^|\  \ \  \    \ \   __/\^|___ \  \_^|        \ \  \___^|\ \  \^|\  \ \  \/  /^|\ \  \ \  \___^|\ \  \   
 echo       \ \   __  \ \  \    \ \  \_^|/__  \ \  \          \ \  \    \ \   __  \ \   ___  \ \  \ \_____  \ \  \  
 echo        \ \  \ \  \ \  \____\ \  \_^|\ \  \ \  \          \ \  \____\ \  \ \  \ \  \\ \  \ \  \^|____^|\  \ \  \ 
 echo         \ \__\ \__\ \_______\ \_______\  \ \__\          \ \_______\ \__\ \__\ \__\\ \__\ \__\____\_\  \ \__\
 echo          \^|__^|\^|__^|\^|_______^|\^|_______^|   \^|__^|           \^|_______^|\^|__^|\^|__^|\^|__^| \^|__^|\^|__^|\_________\^|__^|  v%vers%
 echo                                                                                              \^|_________^|    
 echo.
 echo.
 echo.
   call :koda

 :bas3
 
echo    █████╗ ██╗     ███████╗████████╗     ██████╗ █████╗ ██╗  ██╗██╗███████╗██╗
echo   ██╔══██╗██║     ██╔════╝╚══██╔══╝    ██╔════╝██╔══██╗██║ ██╔╝██║██╔════╝██║
echo   ███████║██║     █████╗     ██║       ██║     ███████║█████╔╝ ██║███████╗██║
echo   ██╔══██║██║     ██╔══╝     ██║       ██║     ██╔══██║██╔═██╗ ██║╚════██║██║
echo   ██║  ██║███████╗███████╗   ██║       ╚██████╗██║  ██║██║  ██╗██║███████║██║
echo   ╚═╝  ╚═╝╚══════╝╚══════╝   ╚═╝        ╚══█╔═╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝╚══════╝╚═╝ v%vers%
echo                                            ╚╝
echo.
echo.                                                                           
 call :koda
 
 :bas4
echo    ▄▄▄       ██▓    ▓█████▄▄▄█████▓    ▄████▄   ▄▄▄       ██ ▄█▀ ██▓  ██████  ██▓
echo  ▒████▄    ▓██▒    ▓█   ▀▓  ██▒ ▓▒   ▒██▀ ▀█  ▒████▄     ██▄█▒ ▓██▒▒██    ▒ ▓██▒
echo  ▒██  ▀█▄  ▒██░    ▒███  ▒ ▓██░ ▒░   ▒▓█    ▄ ▒██  ▀█▄  ▓███▄░ ▒██▒░ ▓██▄   ▒██▒
echo  ░██▄▄▄▄██ ▒██░    ▒▓█  ▄░ ▓██▓ ░    ▒▓▓▄ ▄██▒░██▄▄▄▄██ ▓██ █▄ ░██░  ▒   ██▒░██░
echo   ▓█   ▓██▒░██████▒░▒████▒ ▒██▒ ░    ▒ ▓███▀ ░ ▓█   ▓██▒▒██▒ █▄░██░▒██████▒▒░██░ v%vers%
echo   ▒▒   ▓▒█░░ ▒░▓  ░░░ ▒░ ░ ▒ ░░      ░ ░▒█▒  ░ ▒▒   ▓▒█░▒ ▒▒ ▓▒░▓  ▒ ▒▓▒ ▒ ░░▓  
echo    ▒   ▒▒ ░░ ░ ▒  ░ ░ ░  ░   ░         ░  ▒     ▒   ▒▒ ░░ ░▒ ▒░ ▒ ░░ ░▒  ░ ░ ▒ ░
echo    ░   ▒     ░ ░      ░    ░         ░          ░   ▒   ░ ░░ ░  ▒ ░░  ░  ░   ▒ ░
echo        ░  ░    ░  ░   ░  ░           ░ ░            ░  ░░  ░    ░        ░   ░  
echo.
echo.
echo.
 call :koda                                        

:bas5
echo   ▄▄▄▄▄▄▄▄▄  ▄          ▄▄▄▄▄▄▄▄▄  ▄▄▄▄▄▄▄▄▄       ▄▄▄▄▄▄▄▄▄  ▄▄▄▄▄▄▄▄▄  ▄    ▄  ▄▄▄▄▄▄▄▄▄  ▄▄▄▄▄▄▄▄▄  ▄▄▄▄▄▄▄▄▄ 
echo  ▐░░░░░░░░░▌▐░▌        ▐░░░░░░░░░▌▐░░░░░░░░░▌     ▐░░░░░░░░░▌▐░░░░░░░░░▌▐░▌  ▐░▌▐░░░░░░░░░▌▐░░░░░░░░░▌▐░░░░░░░░░▌
echo  ▐░█▀▀▀▀▀█░▌▐░▌        ▐░█▀▀▀▀▀▀▀  ▀▀▀█░█▀▀▀      ▐░█▀▀▀▀▀▀▀ ▐░█▀▀▀▀▀█░▌▐░▌ ▐░▌  ▀▀▀█░█▀▀▀ ▐░█▀▀▀▀▀▀▀  ▀▀▀█░█▀▀▀ 
echo  ▐░▌     ▐░▌▐░▌        ▐░▌            ▐░▌         ▐░▌        ▐░▌     ▐░▌▐░▌▐░▌      ▐░▌    ▐░             ▐░▌     
echo  ▐░█▄▄▄▄▄█░▌▐░▌        ▐░█▄▄▄▄▄▄▄     ▐░▌         ▐░▌        ▐░█▄▄▄▄▄█░▌▐░▌░▌       ▐░▌    ▐░█▄▄▄▄▄▄▄     ▐░▌     
echo  ▐░░░░░░░░░▌▐░▌        ▐░░░░░░░░░▌    ▐░▌         ▐░▌        ▐░░░░░░░░░▌▐░░▌        ▐░▌    ▐░░░░░░░░░▌    ▐░▌     
echo  ▐░█▀▀▀▀▀█░▌▐░▌        ▐░█▀▀▀▀▀▀▀     ▐░▌         ▐░▌        ▐░█▀▀▀▀▀█░▌▐░▌░▌       ▐░▌     ▀▀▀▀▀▀▀█░▌    ▐░▌     
echo  ▐░▌     ▐░▌▐░▌        ▐░▌            ▐░▌         ▐░▌        ▐░▌     ▐░▌▐░▌▐░▌      ▐░▌            ▐░▌    ▐░▌     
echo  ▐░▌     ▐░▌▐░█▄▄▄▄▄▄▄ ▐░█▄▄▄▄▄▄▄     ▐░▌         ▐░█▄▄▄▄▄▄▄ ▐░▌     ▐░▌▐░▌ ▐░▌  ▄▄▄█░█▄▄▄  ▄▄▄▄▄▄▄█░▌ ▄▄▄█░█▄▄▄ 
echo  ▐░▌     ▐░▌▐░░░░░░░░░▌▐░░░░░░░░░▌    ▐░▌         ▐░░░░░░░░░▌▐░▌     ▐░▌▐░▌  ▐░▌▐░░░░░░░░░▌▐░░░░░░░░░▌▐░░░░░░░░░▌ v%vers%
echo   ▀       ▀  ▀▀▀▀▀▀▀▀▀  ▀▀▀▀▀▀▀▀▀      ▀           ▀▀▀▀▀▀▀▀▀  ▀       ▀  ▀    ▀  ▀▀▀▀▀▀▀▀▀  ▀▀▀▀▀▀▀▀▀  ▀▀▀▀▀▀▀▀▀ 
  call :koda   

:bas6
echo  ▄▄▄· ▄▄▌  ▄▄▄ .▄▄▄▄▄     ▄▄·  ▄▄▄· ▄ •▄ ▪  .▄▄ · ▪  
echo ▐█ ▀█ ██•  ▀▄.▀·•██      ▐█ ▌▪▐█ ▀█ █▌▄▌▪██ ▐█ ▀. ██ 
echo ▄█▀▀█ ██▪  ▐▀▀▪▄ ▐█.▪    ██ ▄▄▄█▀▀█ ▐▀▀▄·▐█·▄▀▀▀█▄▐█· 
echo ▐█ ▪▐▌▐█▌▐▌▐█▄▄▌ ▐█▌·    ▐███▌▐█ ▪▐▌▐█.█▌▐█▌▐█▄▪▐█▐█▌
echo  ▀  ▀ .▀▀▀  ▀▀▀  ▀▀▀     ·▀█▀  ▀  ▀ ·▀  ▀▀▀▀ ▀▀▀▀ ▀▀▀   v%vers%
echo.
echo.
echo.
   call :koda
   
:bas7
echo  ▄▀▀█▄   ▄▀▀▀▀▄     ▄▀▀█▄▄▄▄  ▄▀▀▀█▀▀▄      ▄▀▄▄▄▄   ▄▀▀█▄   ▄▀▀▄ █  ▄▀▀█▀▄   ▄▀▀▀▀▄  ▄▀▀█▀▄   
echo ▐ ▄▀ ▀▄ █    █     ▐  ▄▀   ▐ █    █  ▐     █ █    ▌ ▐ ▄▀ ▀▄ █  █ ▄▀ █   █  █ █ █   ▐ █   █  █  
echo   █▄▄▄█ ▐    █       █▄▄▄▄▄  ▐   █         ▐ █        █▄▄▄█ ▐  █▀▄  ▐   █  ▐    ▀▄   ▐   █  ▐  
echo  ▄▀   █     █        █    ▌     █            █       ▄▀   █   █   █     █    ▀▄   █      █     
echo █   ▄▀    ▄▀▄▄▄▄▄▄▀ ▄▀▄▄▄▄    ▄▀            ▄▀▄▄▄▄▀ █   ▄▀  ▄▀   █   ▄▀▀▀▀▀▄  █▀▀▀    ▄▀▀▀▀▀▄  
echo ▐   ▐     █         █    ▐   █             █  ▄▀ ▐  ▐   ▐   █    ▐  █       █ ▐      █       █ v%vers%
echo           ▐         ▐        ▐             ▐                ▐       ▐       ▐        ▐       ▐            
echo.
echo.
echo.
 call :koda
 
 :bas0
 type C:\AC\uyg\custom\custom.txt
    call :koda
  :tpt
 cls & call "tpt.bat" & exit
  
:basc
echo  Settings ^> ^Title ^> Custom title
echo.
echo   1 Equip the custom title
echo   2 Open the file location of custom.txt file--^>Custom ascii art goes here.
echo   C Back
choice /c 12c /n /m ": "
if errorlevel 3 (
 cls
 call :bsaa
)

if errorlevel 2 (
 cls
 start obas.lnk
 call :baslangic
)

if errorlevel 1 (
 cls
 echo 0 > bsa.txt
 call :baslangic
)

:appadd
echo Settings ^> A/R Appli...^> Add Applications
 echo. 
 echo   1 Add Games
 echo   2 Add Apps
 echo   3 Add Launcher
 echo   C Back
 echo.
choice /c 123c /n /m ": "
if errorlevel 4 cls & call :apps
if errorlevel 3 cls & call :appaddol
if errorlevel 2 cls & call :appadduy
if errorlevel 1 cls & call :appaddo
 pause
 :appaddol
 cls & call "C:\AC\addol.bat"
 

 :appadduy
  cls & call "C:\AC\addu.bat"
  
 :appaddo
 cls & call "C:\AC\addo.bat"
 
 
 :apps
 echo Settings ^> Add/Remove Applications
 echo. 
 echo   1 Add 
 echo   2 Remove
 echo   C Back
 echo.
choice /c 12c /n /m ": "
if errorlevel 3 cls & call :ayar
if errorlevel 2 cls & call :apprem
if errorlevel 1 cls & call :appadd

:apprem
echo Settings ^> A/R Appli...^> Remove Applications
 echo. 
 echo   1 Remove a Game
 echo   2 Remove a App
 echo   3 Remove a Launcher
 echo   C Back
 echo.
choice /c 123c /n /m ": "
if errorlevel 4 cls & call :apps
if errorlevel 3 cls & call :appaddolu
if errorlevel 2 cls & call :appadduyu
if errorlevel 1 cls & call :appaddou
 pause
 :appaddolu
 cls & call "C:\AC\oyunlaukaldırma.bat"
 

 :appadduyu
  cls & call "C:\AC\uygkaldırma.bat"
  
 :appaddou
 cls & call "C:\AC\oyunkaldırma.bat"