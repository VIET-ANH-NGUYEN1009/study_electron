@echo off
echo ========================================
echo    FIX ICON TREN DESKTOP
echo ========================================
echo.

echo Buoc 1: Xoa thu muc out cu...
if exist out (
    rmdir /s /q out
    echo [OK] Da xoa thu muc out
) else (
    echo [INFO] Khong co thu muc out
)
echo.

echo Buoc 2: Rebuild lai app...
call npm run make
echo.

echo Buoc 3: Xoa icon cache cua Windows...
ie4uinit.exe -show
echo [OK] Da refresh icon cache
echo.

echo ========================================
echo    HOAN TAT!
echo ========================================
echo.
echo CAC BUOC TIEP THEO:
echo 1. Xoa shortcut cu tren desktop (neu co)
echo 2. Vao thu muc: out\my-app-win32-x64\
echo 3. Click chuot phai vao my-app.exe
echo 4. Chon "Create shortcut"
echo 5. Keo shortcut ra desktop
echo.
echo HOAC:
echo - Chay file installer trong: out\make\squirrel.windows\x64\
echo - Installer se tao shortcut moi voi icon dung
echo.
pause

