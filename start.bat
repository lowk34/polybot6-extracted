@echo off
echo ================================================
echo   Polymarket Trading Bot - Windows Launcher
echo ================================================
echo.

REM Check if Node.js is installed
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Node.js is not installed!
    echo.
    echo Please install Node.js from: https://nodejs.org/
    echo Choose the LTS version for Windows.
    echo.
    pause
    exit /b 1
)

REM Display Node.js version
echo Node.js version:
node --version
echo.

REM Check if node_modules exists
if not exist "node_modules\" (
    echo Installing dependencies... This may take a few minutes.
    echo.
    call npm install
    if %ERRORLEVEL% NEQ 0 (
        echo.
        echo ERROR: Failed to install dependencies!
        echo Please check your internet connection and try again.
        echo.
        pause
        exit /b 1
    )
    echo.
    echo Dependencies installed successfully!
    echo.
)

REM Start the bot
echo ================================================
echo   Starting the Polymarket Trading Bot...
echo ================================================
echo.
echo The bot will start on: http://localhost:5000
echo.
echo When you see "serving on port 5000", open your browser to:
echo   http://localhost:5000
echo.
echo To stop the bot, press Ctrl+C in this window.
echo.
echo ================================================
echo.

call npm run dev

REM If the bot stops, pause so user can see any errors
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ERROR: The bot stopped with an error!
    echo Check the error messages above.
    echo.
)

pause
