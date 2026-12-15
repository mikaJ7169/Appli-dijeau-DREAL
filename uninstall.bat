@echo off
chcp 65001 >nul 2>&1
setlocal
set "APP_NAME=Dijeau DREAL"
set "INSTALL_DIR=%LOCALAPPDATA%\DijeauDREAL"

echo Desinstallation de %APP_NAME%...
del /Q "%USERPROFILE%\Desktop\%APP_NAME%.lnk" 2>nul
del /Q "%APPDATA%\Microsoft\Windows\Start Menu\Programs\%APP_NAME%.lnk" 2>nul
rmdir /S /Q "%INSTALL_DIR%" 2>nul

echo Termine. (Les donnees sauvegardees dans le navigateur sont conservees ;
echo pensez a faire un Export JSON depuis l'application si vous voulez les garder.)
pause
