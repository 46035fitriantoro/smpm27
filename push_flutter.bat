@echo off
setlocal
:: ====================================================
:: PUSH FLUTTER - SMPM27
::
:: Repo GitHub : 46035fitriantoro/smpm27
:: flutter-smpm27 -> branch main -> smpm27.apk + smpm27.aab
::
:: Setiap push memicu workflow build.yml di branch main.
:: Hasil build diunduh dari tab Actions -> run -> Artifacts.
:: ====================================================

set ROOT=D:\laragon\www\smpm27
:: Format tanggal: DD/MM/YYYY HH:MM
set WAKTU=%date% %time:~0,5%

call :push flutter-smpm27 main

echo.
echo === SELESAI! Buka tab Actions di GitHub, cek build ===
pause
exit /b 0

:push
echo.
echo === %~1 ke branch %~2 ===
if not exist "%ROOT%\%~1" (
    echo GAGAL: folder %ROOT%\%~1 tidak ditemukan
    exit /b 1
)
cd /d "%ROOT%\%~1"
git rev-parse --verify --quiet %~2 >nul 2>&1
if errorlevel 1 (
    git checkout -b %~2
) else (
    git checkout %~2
)
git add -A
git diff --cached --quiet
if errorlevel 1 (
    git commit -m "%WAKTU% %~1"
) else (
    echo Tidak ada perubahan, pakai commit terakhir.
)
git push -u origin %~2
if errorlevel 1 (
    echo GAGAL PUSH %~1 - cek koneksi/akun GitHub
) else (
    echo OK: %~1 terpush ke branch %~2
)
exit /b 0
