@echo off
setlocal
:: ====================================================
:: PUSH FLUTTER - SMPMUH27
::
:: Remote saat ini: 46035fitriantoro/smpm27 (cek: git remote -v)
:: Folder ini  -> branch main -> smpmuh27.apk + smpmuh27.aab
::
:: Setiap push memicu workflow build.yml di branch main.
:: Hasil build diunduh dari tab Actions -> run -> Artifacts.
:: ====================================================

:: Format tanggal: DD/MM/YYYY HH:MM
set WAKTU=%date% %time:~0,5%

echo.
echo === Push SMPMUH27 ke branch main ===
cd /d "%~dp0"
git rev-parse --verify --quiet main >nul 2>&1
if errorlevel 1 (
    git checkout -b main
) else (
    git checkout main
)
git add -A
git diff --cached --quiet
if errorlevel 1 (
    git commit -m "%WAKTU% smpmuh27"
) else (
    echo Tidak ada perubahan, pakai commit terakhir.
)
git push -u origin main
if errorlevel 1 (
    echo GAGAL PUSH - cek koneksi/akun GitHub
) else (
    echo OK: terpush ke branch main
)

echo.
echo === SELESAI! Buka tab Actions di GitHub, cek build ===
pause
exit /b 0
