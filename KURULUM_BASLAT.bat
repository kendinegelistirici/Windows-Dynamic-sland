@echo off
title DynamicIsland Kurulum Sihirbazý
color 0f
cls
echo ==================================================
echo   DynamicIsland - Guvenli ve Seffaf Kurulum
echo ==================================================
echo.
echo Bu islem uygulamayi C:\DynamicIsland klasorune kopyalayacak
echo ve Masaustune kisayol olusturacaktir.
echo.
pause
echo.
echo [1/3] Klasor olusturuluyor...
if not exist "C:\DynamicIsland" mkdir "C:\DynamicIsland"
echo.
echo [2/3] Dosyalar kopyalaniyor...
xcopy /s /e /y "DynamicIsland_Dosyalari\*.*" "C:\DynamicIsland\"
echo.
echo [3/3] Kisayol olusturuluyor...
set SCRIPT="%TEMP%\%RANDOM%-%RANDOM%-%RANDOM%-%RANDOM%.vbs"
echo Set oWS = WScript.CreateObject("WScript.Shell") >> %SCRIPT%
echo sLinkFile = "%USERPROFILE%\Desktop\DynamicIsland.lnk" >> %SCRIPT%
echo Set oLink = oWS.CreateShortcut(sLinkFile) >> %SCRIPT%
echo oLink.TargetPath = "C:\DynamicIsland\DynamicIsland.exe" >> %SCRIPT%
echo oLink.WorkingDirectory = "C:\DynamicIsland" >> %SCRIPT%
echo oLink.Save >> %SCRIPT%
cscript /nologo %SCRIPT%
del %SCRIPT%
echo.
echo ==================================================
echo   KURULUM TAMAMLANDI!
echo   Masaustundeki kisayol ile baslayabilirsiniz.
echo ==================================================
echo.
pause
