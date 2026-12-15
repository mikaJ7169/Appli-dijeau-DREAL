@echo off
chcp 65001 >nul 2>&1
setlocal
set "APP_NAME=Dijeau DREAL"
set "INSTALL_DIR=%LOCALAPPDATA%\DijeauDREAL"
set "SRC=%~dp0index.html"

echo ============================================
echo   Installation de %APP_NAME%
echo ============================================
echo.

if not exist "%SRC%" (
    echo ERREUR : le fichier index.html est introuvable a cote de ce script.
    pause
    exit /b 1
)

if not exist "%INSTALL_DIR%" mkdir "%INSTALL_DIR%"
copy /Y "%SRC%" "%INSTALL_DIR%\dijeau-dreal.html" >nul

powershell -NoProfile -Command "$ws = New-Object -ComObject WScript.Shell; $s = $ws.CreateShortcut([Environment]::GetFolderPath('Desktop') + '\%APP_NAME%.lnk'); $s.TargetPath = '%INSTALL_DIR%\dijeau-dreal.html'; $s.WorkingDirectory = '%INSTALL_DIR%'; $s.Save()"
powershell -NoProfile -Command "$ws = New-Object -ComObject WScript.Shell; $s = $ws.CreateShortcut([Environment]::GetFolderPath('Programs') + '\%APP_NAME%.lnk'); $s.TargetPath = '%INSTALL_DIR%\dijeau-dreal.html'; $s.WorkingDirectory = '%INSTALL_DIR%'; $s.Save()"

echo.
echo Installation terminee.
echo Raccourcis crees :
echo   - Bureau : %APP_NAME%.lnk
echo   - Menu Demarrer : %APP_NAME%.lnk
echo.
echo L'application s'ouvre dans votre navigateur par defaut.
echo Les donnees sont sauvegardees automatiquement et localement.
echo.
pause
