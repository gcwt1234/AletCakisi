@echo off
chcp 65001
:baslangic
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
 echo       1 Oyun
 echo       2 Uygulamalar
 echo       3 OyunLauncher
 echo       4 Dosya İşleri
 echo       5 Güç Seçenekleri
 echo       6 Ayarlar
 echo       7 Gorev Yoneticisi
 echo       X Hava Durumu
 echo       C Kapat  :(
 echo.
choice /c 1234567xcpğ /n /m "Seciminiz: "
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
 echo Ayrıntılar
 echo.
 echo   Alet Cakisi v%vers% -Made by F.E.P.
 echo.
 echo    Çıkmak için(C)
 choice /c c /n /m "Seciminiz: "
 if errorlevel 1 cls & call :baslangic
 pause
 
:dosya
 echo Dosya isleri
 echo. 
 echo   1 Temp Prefetch Temizleme
 echo   2 Alet Cakisinin Dosya Konumunu Ac 
 echo   C Geri
 echo.
 choice /c 12c /n /m "Seciminiz: "
if errorlevel 3 cls & call :baslangic
if errorlevel 2 cd "C:\AC" & start ac.lnk & cls & call :baslangic
if errorlevel 1 cls & call :tpt
 pause
 :guc
 echo Güc Seçenekleri
 echo Güc Seçenekleri
 echo. 
 echo   1 Bilgisayarı Kapat
 echo   2 Bilgisayarı Yeniden Başlat
 echo   C Geri
 echo.
 choice /c 12c /n /m "Seciminiz: "
 if errorlevel 3 cls & call :baslangic
if errorlevel 2 cls & shutdown /r /t 0
if errorlevel 1 cls & shutdown /s /t 0
 pause
 
 :hava
cls
curl wttr.in

echo.
echo.
echo    C Geri
echo.
choice /c c /n /m "Seciminiz: "
if errorlevel 1 cls & call :baslangic

 
:ayar
echo Ayarlar
 echo. 
 echo   1 Yazı Rengi
 echo   2 Zaman
 echo   3 Başlık
 echo   4 Aplikasyon Ekleme/Kaldırma
 echo   C Geri
 echo.
choice /c 1234c /n /m "Seciminiz: "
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
 echo Gorev Basarılı.Geri Gitmek icin 1
 choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & call :baslangic

:renk
echo Ayarlar ^> Yazı Rengi
 echo. 
 echo   1 Kapalı Renkler
 echo   2 Açık Renkler
 echo   C Geri
 echo.
choice /c 12c /n /m "Seciminiz: "
 if errorlevel 3 cls & call :ayar
if errorlevel 2 cls & call :arenk
if errorlevel 1 cls & call :krenk
:krenk
echo Ayarlar ^> Yazı Rengi ^> Kapali Renkler
 echo. 
 echo   1 Mavi
 echo   2 Yesil
 echo   3 Aqua Rengi
 echo   4 Kırmızı
 echo   5 Mor
 echo   6 Sarı
 echo   7 Beyaz
 echo   8 Gri
 echo   C Geri
 echo.
choice /c 12345678c /n /m "Seciminiz: "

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
echo Ayarlar ^> Yazı Rengi ^> Açık renkler
 echo. 
 echo   1 Mavi
 echo   2 Yesil
 echo   3 Aqua Rengi
 echo   4 Kırmızı
 echo   5 Mor
 echo   6 Sarı
 echo   7 Beyaz
 echo   C Geri
 echo.
choice /c 1234567c /n /m "Seciminiz: "

if errorlevel 8 (
 cls
 call :ayar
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
echo Ayarlar ^> Zaman
 echo. 
 echo   1 Tarih
 REM echo   2 Saat
 echo   C Geri
 echo.
 choice /c 1c /n /m "Seciminiz: "
 REM if errorlevel 2 cls & call :saat
 if errorlevel 2 cls & call :ayar
 if errorlevel 1 cls & call :tarih
 pause
 
 :tarih
 echo Ayarlar ^> Zaman ^> Tarih
 echo. 
 echo   1 Tarihi Goster
 echo   2 Tarihi Gosterme
 echo   C Geri
 echo.
 choice /c 12c /n /m "Seciminiz: "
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

REM :saat
 REM echo Ayarlar > Zaman > Saati Goster 
 REM echo. 
 REM echo   1 Saati Goster
 REM echo   2 Saati Gosterme
 REM echo   C Geri
 REM echo.
 REM set /p input=.%BS%
REM if /I "%input%"=="1" (
 REM cls
 REM echo 1 > saat.txt
 REM call :baslangic
REM )

REM if /I "%input%"=="2" (
 REM cls
 REM echo 2 > saat.txt
 REM call :baslangic
REM )
 REM if errorlevel c cls & call :baslangic
 REM pause

:sys
 cls
 systeminfo
 echo.
 echo Gorev Basarılı.Geri Gitmek icin 1
 choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & call :baslangic
 
 :bsaa
 echo Ayarlar ^> Baslik
 echo. 
 echo   1 Classic
 echo   2 3D-ASCII
 echo   3 ANSI SHADOW
 echo   4 BLOODY
 echo   5 ELECTRONİC
 echo   6 ELİTE
 echo   7 THİS
 echo   8 Özel --^>Kendi istediğiniz başlığı yapabilirsiniz!yapmak için tıklayın.
 echo   C Geri
 echo.
choice /c 12345678c /n /m "Seciminiz: "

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
 type C:\AC\uyg\ÖzelBaşlık\ÖzelBaşlık.txt
    call :koda
  :tpt
 cls & call "tpt.bat" & exit
  
:basc
echo   Ayarlar ^> Başlık ^> Özel Başlık
echo.
echo   1 Özel Başlığı Seç
echo   2 ÖzelBaşlık.txt dosyasının konumunu aç--^>İstediğiniz başlığı bu metin belgesine yazın.
echo   C Geri
choice /c 12c /n /m "Seciminiz: "
if errorlevel 3 (
 cls
 call :baslangic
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
echo Ayarlar ^> Aplikasyon Ekle/Kaldır ^> Ekle
 echo. 
 echo   1 Oyun Ekleme
 echo   2 Uygulama Ekleme
 echo   3 Oyun Launcher'i Ekleme
 echo   C Geri
 echo.
choice /c 123c /n /m "Seciminiz: "
if errorlevel 4 cls & call :baslangic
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
 echo Ayarlar ^> Aplikasyon Ekle/Kaldır
 echo. 
 echo   1 Ekle
 echo   2 Kaldır
 echo   C Geri
 echo.
choice /c 12c /n /m "Seciminiz: "
if errorlevel 3 cls & call :baslangic
if errorlevel 2 cls & call :apprem
if errorlevel 1 cls & call :appadd

:apprem
echo Ayarlar ^> Aplikasyon Ekle/Kaldır ^> Kaldır
 echo. 
 echo   1 Oyun Kaldır
 echo   2 Uygulama Kaldır
 echo   3 Oyun Launcher'i Kaldır
 echo   C Geri
 echo.
choice /c 123c /n /m "Seciminiz: "
if errorlevel 4 cls & call :baslangic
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