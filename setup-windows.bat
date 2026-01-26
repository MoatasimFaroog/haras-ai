@echo off
echo ====================================
echo Haras AI - Windows Setup Script
echo ====================================
echo.

REM Check if Node.js is installed
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Node.js is not installed!
    echo Please download and install Node.js from: https://nodejs.org/
    echo.
    pause
    exit /b 1
)

echo [1/4] Node.js found: 
node --version
echo.

REM Check if PostgreSQL is installed
where psql >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo WARNING: PostgreSQL command line tools not found in PATH
    echo Make sure PostgreSQL is installed and running
    echo Download from: https://www.postgresql.org/download/windows/
    echo.
)

echo [2/4] Installing dependencies...
call npm install
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Failed to install dependencies
    pause
    exit /b 1
)
echo.

REM Check if .env file exists
if not exist ".env" (
    echo [3/4] Creating .env file from template...
    copy .env.example .env
    echo.
    echo IMPORTANT: Please edit the .env file with your configuration:
    echo - Database connection string
    echo - JWT secrets
    echo - GitHub token
    echo.
    echo Press any key to open .env file in notepad...
    pause >nul
    notepad .env
) else (
    echo [3/4] .env file already exists
)
echo.

echo [4/4] Setup complete!
echo.
echo To start the application, run:
echo   npm start
echo.
echo Or to build a Windows executable, run:
echo   npm run build:exe
echo.
echo The application will be available at: http://localhost:5000
echo.
pause
