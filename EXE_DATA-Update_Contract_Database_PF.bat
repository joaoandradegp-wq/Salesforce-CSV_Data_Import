@echo off
setlocal
cd /d "%~dp0"

echo ================================================
echo  Update Contract Database PF - Gerar Executavel
echo ================================================
echo.

where py >nul 2>&1
if errorlevel 1 (
    echo [ERRO] O comando "py" nao foi encontrado.
    echo Instale o Python e marque "Add python.exe to PATH".
    goto :fim
)

py -m PyInstaller --version >nul 2>&1
if errorlevel 1 (
    echo PyInstaller nao encontrado. Instalando...
    py -m pip install pyinstaller
    if errorlevel 1 (
        echo [ERRO] Nao foi possivel instalar o PyInstaller.
        goto :fim
    )
)

call :build DATA-Update_Contract_Database_PF
if errorlevel 1 goto :fim

if exist build rmdir /s /q build
if exist dist rmdir /s /q dist
if exist DATA-Update_Contract_Database_PF.spec del /q DATA-Update_Contract_Database_PF.spec

echo.
echo ==========================================
echo  Pronto! Executavel gerado nesta pasta:
echo    DATA-Update_Contract_Database_PF.exe
echo ==========================================
goto :fim


:build
echo.
echo --- Gerando %~1.exe ---

if not exist "%~1.py" (
    echo [ERRO] Arquivo "%~1.py" nao encontrado nesta pasta.
    exit /b 1
)

set "ICONE="
if exist "%~1.ico" (
    set "ICONE=--icon=%~1.ico"
) else (
    echo Aviso: "%~1.ico" nao encontrado, gerando sem icone.
)

py -m PyInstaller --onefile --noconsole --clean %ICONE% "%~1.py"
if errorlevel 1 (
    echo [ERRO] Falha ao gerar %~1.exe.
    exit /b 1
)

copy /y "dist\%~1.exe" "%~dp0%~1.exe" >nul
if errorlevel 1 (
    echo [ERRO] Nao consegui copiar %~1.exe. Feche o programa se ele estiver aberto.
    exit /b 1
)

exit /b 0


:fim
echo.
pause
endlocal
