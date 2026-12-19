@echo off
chcp 65001
cls
call :stage1


:stage1
echo Merhabalar! Alet Çakısına hoşgeldiniz!
echo.
echo   --^>Devam etmek için 1
choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & call :stage2
pause

:stage2
echo Uygulamayı ilk kez açtığınız için bu ekranı görüyorsunuz.
echo.
echo   --^>Devam etmek için 1
choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & call :stage3
pause

:stage3
echo Bu ekran uygulamanın kullanım rehberidir.
echo.
echo   --^>Devam etmek için 1
choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & call :stage4
pause

:stage4
echo Uygulama 6 bölümden oluşur.
echo.
echo   --^>Devam etmek için 1
choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & call :stagep
pause

:stagep
echo Seçenekler dışında herhangi bir seçim yaparsanız program sizi ufak bir sesle uyarır.Deneyebilirsiniz!
echo.
echo   --^>Devam etmek için 1
choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & call :stage5
pause

:stage5
echo Bölümleri şimdi sırayla anlatacağım--^>
echo.
echo   --^>Devam etmek için 1
choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & call :stage6
pause

:stage6
echo --^>UYGULAMALAR,OYUNLAR
echo.
echo 1:Uygulamalar,Oyunlar:Menüde görmek istediğiniz uygulamaları veya oyunları artık menüye ekleyebilirsiniz!
echo.
echo   --^>Devam etmek için 1
choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & call :stage7
pause

:stage7
echo 1:Uygulamalar,Oyunlar:Alet çakısı açıldıktan sonra ayarlardan "Aplikasyon Ekle" seçeneğini tuşlayın.Ekleyeceğinin aplikasyonun kategorisine göre "Oyun,Uygulama,O.Launcher" seçeneklerinden birini tuşlayıp talimatları takip edin.
echo.
echo   --^>Devam etmek için 1
choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & call :stage13
pause

:stage8
echo 1:Uygulamalar,Oyunlar:Açılan klasörde "oyunlar,uygulamalar,oyunlauncher" klasörleri bulunmakta.
echo.
echo   --^>Devam etmek için 1
choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & call :stage9
pause

:stage9
echo 1:Uygulamalar,Oyunlar:Eklemek istediğiniz uygulamanın kısayolunu kopyalayıp kategorisine uygun şekilde 3 klasörden birine yapıştırın.
echo.
echo   --^>Devam etmek için 1
choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & call :stage10
pause

:stage10
echo 1:Uygulamalar,Oyunlar:İşte bu kadar!Artık eklediğiniz uygulama veya oyun menüde gözükecektir!
echo.
echo   --^>Devam etmek için 1
choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & call :stage11
pause

:stage11
echo 1:Uygulamalar,Oyunlar:UYARI!:Kopyaladığınız dosya sadece ".exe,.lnk,.jar,.url" uzantılarına sahip olmalı,aksi takdirde gözükmez!
echo.
echo   --^>Devam etmek için 1
choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & call :stage12
pause

:stage12
echo 1:Uygulamalar,Oyunlar:Uzantıyı görmek için dosyaya sağ tıklayıp --^>Özellikler--^>Genel
echo.
echo   --^>Devam etmek için 1
choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & call :stage13
pause

:stage13
echo 2--^>DOSYA İŞLERİ
echo.
echo 2:Dosya İşleri:İsmi biraz garip ama kullanışlı birşey.
echo.
echo   --^>Devam etmek için 1
choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & call :stage14
pause

:stage14
echo 2:Dosya İşleri:İçerisinde 2 seçenek var:Temp Prefetch Temizleme,Alet Çakısının Dosya Konumunu Aç.
echo.
echo   --^>Devam etmek için 1
choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & call :stage15
pause

:stage15
echo 2:Dosya İşleri:Temp Prefetch Temizleme,bilgisayarın önbelleğini temizler.Seçtikten sonra sadece "Yes" anlamına gelen "y" harfini 3 kez basmanız yeterli.Kendisi yapar.
echo.
echo   --^>Devam etmek için 1
choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & call :stage16
pause

:stage16
echo 2:Dosya İşleri:Alet Çakısının Dosya Konumunu Aç,ismindende anlaşılacağı üzere AÇ'nin dosya konumunu açar.Bu özellik uygulamaları hızlıca eklemek için kullanılabilir.
echo.
echo   --^>Devam etmek için 1
choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & call :stage17
pause

:stage17
echo 3--^>GÜÇ SEÇENEKLERİ
echo.
echo 3:Güç Seçenekleri:Cihazınızı kapatıp yeniden başlatmanızı sağlar.
echo.
echo   --^>Devam etmek için 1
choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & call :stage18
pause

:stage18
echo 4--^>AYARLAR
echo.
echo 4:Ayarlar:AÇ'nin arayüzünündeki renk,başlık stili ve tarih göstergesini değiştirmenize olanak sağlar.
echo.
echo   --^>Devam etmek için 1
choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & call :stage19
pause

:stage19
echo --^>GÖREV YÖNETİCİSİ
echo.
echo 5:Görev Yöneticisi:Görev yöneticisini daha havalı bir şekilde sunar.
echo.
echo   --^>Devam etmek için 1
choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & call :stage20
pause

:stage20
echo --^>HAVA DURUMU
echo.
echo 6:Hava Durumu:Hava Durumunu daha havalı bir şekilde sunar.
echo.
echo   --^>Devam etmek için 1
choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & call :stage21
pause

:stage21
echo Hepsi bu kadar!Şimdibu ekran kapanacak ve asıl uygulama açılacak!
echo.
echo   --^>Devam etmek için 1
echo 0 > basg.txt
choice /c 1 /n /m "Seciminiz: "
 if errorlevel 1 cls & call "C:\AC\anakod.bat"
pause