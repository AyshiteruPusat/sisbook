@echo off
setlocal
title Pasang Pendamping Ayshiteru Office

echo ============================================
echo  Pasang Pendamping Ayshiteru Office
echo ============================================
echo.
echo Program kecil ini membuat tombol Buka di website
echo kantor bisa membuka Muse tiap karyawan di
echo Chromium/Chrome, dengan profil terpisah.
echo.

set "SUMBER=%~dp0Buka-Muse.ps1"
set "TUJUAN_DIR=%LOCALAPPDATA%\AyshiteruOffice"
set "TUJUAN=%TUJUAN_DIR%\Buka-Muse.ps1"

if not exist "%SUMBER%" (
  echo Berkas Buka-Muse.ps1 tidak ketemu di folder ini.
  echo Unduh Buka-Muse.ps1 juga, taruh satu folder
  echo dengan berkas ini, lalu jalankan lagi.
  echo.
  pause
  exit /b 1
)

if not exist "%TUJUAN_DIR%" mkdir "%TUJUAN_DIR%"
copy /Y "%SUMBER%" "%TUJUAN%" >nul
if errorlevel 1 (
  echo Gagal menyalin berkas. Coba jalankan lagi.
  pause
  exit /b 1
)

rem Daftarkan alamat ayshiteru-office:// untuk pengguna ini saja (HKCU).
reg add "HKCU\Software\Classes\ayshiteru-office" /ve /d "URL:Ayshiteru Office" /f >nul
reg add "HKCU\Software\Classes\ayshiteru-office" /v "URL Protocol" /d "" /f >nul
reg add "HKCU\Software\Classes\ayshiteru-office\shell\open\command" /ve /d "powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File \"%TUJUAN%\" \"%%1\"" /f >nul
if errorlevel 1 (
  echo Gagal mendaftarkan pendamping. Coba jalankan lagi.
  pause
  exit /b 1
)

echo Beres. Pendamping sudah terpasang.
echo.
echo Sekarang kembali ke website kantor, klik Buka
echo pada karyawan. Kalau browser bertanya, pilih
echo Izinkan / Buka Ayshiteru Office.
echo.
echo Login Muse karyawan dilakukan sekali di jendela
echo Chromium/Chrome yang terbuka.
echo.
pause
endlocal
