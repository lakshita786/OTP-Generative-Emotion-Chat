@echo off
REM Emotion Chat - Setup and Run Script for Windows

echo.
echo ========================================
echo   Emotion Chat - Setup & Run
echo ========================================
echo.

REM Check if node_modules exists
if not exist "node_modules\" (
    echo Installing dependencies...
    echo.
    call npm install
    if %ERRORLEVEL% neq 0 (
        echo.
        echo ERROR: Failed to install dependencies.
        echo Please ensure Node.js and npm are installed.
        echo Download from: https://nodejs.org/
        pause
        exit /b 1
    )
    echo.
    echo Dependencies installed successfully!
    echo.
) else (
    echo Dependencies already installed.
    echo.
)

echo Starting development server...
echo.
echo The app will open at: http://localhost:8080/
echo.
echo Press Ctrl+C to stop the server.
echo.

call npm run dev

pause
