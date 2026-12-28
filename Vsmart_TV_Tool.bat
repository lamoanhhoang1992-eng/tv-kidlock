@echo off
chcp 65001 >nul
title Cong cu Cai dat TV KidLock & Don rac TV Vsmart

if not exist "%~dp0adb.exe" (
    echo [LOI] Khong tim thay adb.exe!
    echo Hay dat file Vsmart_TV_Tool.bat nay cung thu muc voi adb.exe (Android Platform-Tools).
    pause
    exit /b
)

:CONNECT
cls
echo ============================================================
echo   CONG CU CAI DAT TV KIDLOCK, CAP QUYEN & DON RAC TV VSMART
echo ============================================================
set /p TV_IP="Nhap dia chi IP cua TV Vsmart (VD: 192.168.1.15): "
echo Dang ket noi toi %TV_IP%...
"%~dp0adb.exe" disconnect >nul 2>nul
"%~dp0adb.exe" connect %TV_IP%:5555
echo.
echo [LUU Y] Nhin len man hinh TV va bam "CHO PHEP" (Allow) neu hoi!
pause

:MENU
cls
echo ============================================================
echo   DA KET NOI TV: %TV_IP%
echo ============================================================
echo   1. Cai dat file APK TV KidLock (keo tha app-debug.apk)
echo   2. Cap FULL quyen khoa 4 app (Overlay + Usage Stats + Chay nen)
echo   3. Kiem tra ten goi SmartTube / YouTube / FPT Play / TV360
echo   4. Go nhanh app thua mac dinh cua Google (An toan)
echo   5. Tim va go app thua bat ky theo tu khoa
echo   6. Khoi phuc lai mot app da lo go
echo   0. Thoat
echo ============================================================
set /p CHOICE="Chon chuc nang (0-6): "

if "%CHOICE%"=="1" goto INSTALL_APK
if "%CHOICE%"=="2" goto GRANT_ALL
if "%CHOICE%"=="3" goto CHECK_4APPS
if "%CHOICE%"=="4" goto DEBLOAT_QUICK
if "%CHOICE%"=="5" goto DEBLOAT_CUSTOM
if "%CHOICE%"=="6" goto RESTORE_APP
if "%CHOICE%"=="0" exit /b
goto MENU

:INSTALL_APK
echo.
set /p APK_PATH="Keo tha file app-debug.apk vao day roi bam Enter: "
set APK_PATH=%APK_PATH:"=%
"%~dp0adb.exe" install -r "%APK_PATH%"
echo.
echo [GOI Y] Cai xong hay chon tiep muc 2 de cap du quyen!
pause
goto MENU

:GRANT_ALL
echo.
echo Dang cap quyen SYSTEM_ALERT_WINDOW (Hien thi de len SmartTube/YouTube/FPT Play/TV360)...
"%~dp0adb.exe" shell appops set com.tv.kidlock SYSTEM_ALERT_WINDOW allow
echo Dang cap quyen GET_USAGE_STATS (Theo doi 4 ung dung dang mo)...
"%~dp0adb.exe" shell appops set com.tv.kidlock GET_USAGE_STATS allow
echo Dang cho phep chay nen khong bi he thong tat (Doze whitelist)...
"%~dp0adb.exe" shell dumpsys deviceidle whitelist +com.tv.kidlock
echo Dang khoi chay ung dung TV KidLock...
"%~dp0adb.exe" shell am start -n com.tv.kidlock/.MainActivity
echo.
echo HOAN TAT! Hay mo TV KidLock tren TV (PIN mac dinh: 1234) de kiem tra trang thai "DA BAT"!
pause
goto MENU

:CHECK_4APPS
echo.
echo --- Cac goi lien quan SmartTube / ReVanced / YouTube / FPT Play / TV360 ---
"%~dp0adb.exe" shell pm list packages | findstr /i "smarttube teamsmart liskovsoft revanced youtube fptplay fpt.play tv360"
echo ---------------------------------------------------------------------------
echo Tat ca cac goi tren deu da duoc TV KidLock tu dong quet trong Muc 1!
pause
goto MENU

:DEBLOAT_QUICK
echo.
echo Dang go cac app mac dinh thua cua Google (Play Movies, Play Music, Play Games)...
for %%p in (
    com.google.android.videos
    com.google.android.music
    com.google.android.play.games
    com.google.android.youtube.tvmusic
) do (
    echo - Dang xu ly: %%p
    "%~dp0adb.exe" shell pm uninstall -k --user 0 %%p
)
echo Da don dep xong!
pause
goto MENU

:DEBLOAT_CUSTOM
echo.
set /p KEYWORD="Nhap tu khoa ten app muon tim (VD: vsmart, vieon, netflix): "
"%~dp0adb.exe" shell pm list packages | findstr /i "%KEYWORD%"
set /p PKG="Nhap chinh xac ten goi muon go (bo trong de quay lai): "
if "%PKG%"=="" goto MENU
"%~dp0adb.exe" shell pm uninstall -k --user 0 %PKG%
pause
goto MENU

:RESTORE_APP
echo.
set /p RES_PKG="Nhap ten goi app muon khoi phuc: "
if "%RES_PKG%"=="" goto MENU
"%~dp0adb.exe" shell cmd package install-existing %RES_PKG%
pause
goto MENU
