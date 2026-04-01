@echo off
chcp 65001 >nul 2>&1
title AIForce Claude Code

:: Resolve project root (where this .cmd lives)
set "ROOT=%~dp0"
cd /d "%ROOT%"

:: Find bun
set "BUN=%USERPROFILE%\.bun\bin\bun.exe"
if exist "%BUN%" goto :found_bun
where bun >nul 2>&1
if %errorlevel%==0 (
    for /f "delims=" %%i in ('where bun') do set "BUN=%%i"
    goto :found_bun
)
echo [ERROR] Bun runtime not found.
echo Please install Bun first.
pause
exit /b 1

:found_bun
:: Check .env
if not exist ".env" if exist ".env.example" copy ".env.example" ".env" >nul

:: Check node_modules
if not exist "node_modules" (
    echo [INFO] Installing dependencies ...
    "%BUN%" install
)

:: Launch TUI
echo Starting AIForce Claude Code...
"%BUN%" --env-file=.env ./src/entrypoints/cli.tsx %*
pause
