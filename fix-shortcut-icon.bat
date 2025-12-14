@echo off
chcp 65001 >nul
echo ========================================
echo    SỬA ICON SHORTCUT TRÊN DESKTOP
echo ========================================
echo.
echo Icon trên desktop sẽ giống với icon trên taskbar
echo (cả hai đều lấy từ file .exe)
echo.

set "DESKTOP=%USERPROFILE%\Desktop"
set "EXE_PATH=%~dp0out\my-app-win32-x64\my-app.exe"

echo Đang kiểm tra file .exe...
if not exist "%EXE_PATH%" (
    echo [ERROR] Khong tim thay file .exe!
    echo Duong dan: %EXE_PATH%
    echo.
    echo Vui long chay: npm run make
    echo de build app truoc.
    pause
    exit /b 1
)
echo [OK] Tim thay file .exe
echo.

echo Tim shortcut tren desktop...
set "SHORTCUT_FOUND=0"
for %%F in ("%DESKTOP%\my-app.lnk") do (
    if exist "%%F" (
        set "SHORTCUT_FOUND=1"
        echo [INFO] Tim thay shortcut: %%F
        echo.
        echo Dang xoa shortcut cu...
        del /f /q "%%F" 2>nul
        if errorlevel 1 (
            echo [WARNING] Khong the xoa shortcut. Vui long xoa thu cong.
        ) else (
            echo [OK] Da xoa shortcut cu
        )
    )
)

if "%SHORTCUT_FOUND%"=="0" (
    echo [INFO] Khong tim thay shortcut cu
)

echo.
echo Dang tao shortcut moi...
powershell -Command "$WshShell = New-Object -ComObject WScript.Shell; $Shortcut = $WshShell.CreateShortcut('%DESKTOP%\my-app.lnk'); $Shortcut.TargetPath = '%EXE_PATH%'; $Shortcut.WorkingDirectory = '%~dp0out\my-app-win32-x64'; $Shortcut.IconLocation = '%EXE_PATH%,0'; $Shortcut.Description = 'My Electron Application'; $Shortcut.Save()"

if errorlevel 1 (
    echo [ERROR] Khong the tao shortcut!
    echo.
    echo Vui long tao thu cong:
    echo 1. Vao thu muc: out\my-app-win32-x64\
    echo 2. Click chuot phai vao my-app.exe
    echo 3. Chon "Create shortcut"
    echo 4. Keo shortcut ra desktop
) else (
    echo [OK] Da tao shortcut moi voi icon dung!
)

echo.
echo Dang refresh desktop...
powershell -Command "[System.Windows.Forms.SendKeys]::SendWait('{F5}')" 2>nul
timeout /t 1 >nul

echo.
echo ========================================
echo    HOAN TAT!
echo ========================================
echo.
echo Shortcut moi da duoc tao tren desktop.
echo Icon se giong voi icon tren taskbar.
echo.
echo Neu icon van chua doi, thu:
echo 1. Refresh desktop (F5)
echo 2. Hoac restart Windows Explorer
echo.
pause

