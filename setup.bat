@echo off
setlocal enabledelayedexpansion

REM AI Workflow Builder - Windows Setup Script
REM ============================================

set PROJECT_NAME=AI Workflow Builder
set PORT=8000
set MAIN_FILE=fully_functional_ai_workflow_builder.html
set TEST_FILE=workflow_test_suite.html
set SAMPLE_FILE=sample_business_report.txt

echo.
echo =======================================================
echo           🤖 AI Workflow Builder Setup 🤖
echo =======================================================
echo.

REM Function to print colored output (basic)
echo [INFO] Starting AI Workflow Builder setup...
echo.

REM Check Python availability
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Python not found. Please install Python 3.x
    echo         Visit: https://www.python.org/downloads/
    pause
    exit /b 1
) else (
    echo [INFO] ✅ Python found: 
    python --version
)

REM Check required files
echo [INFO] Checking required files...

if exist "%MAIN_FILE%" (
    echo [INFO] ✅ Main file found: %MAIN_FILE%
) else (
    echo [ERROR] ❌ Main file not found: %MAIN_FILE%
    echo.
    echo Please make sure you're running this script from the correct directory.
    pause
    exit /b 1
)

if exist "%TEST_FILE%" (
    echo [INFO] ✅ Test file found: %TEST_FILE%
) else (
    echo [WARN] ⚠️  Test file not found: %TEST_FILE%
)

if exist "%SAMPLE_FILE%" (
    echo [INFO] ✅ Sample data found: %SAMPLE_FILE%
) else (
    echo [WARN] ⚠️  Sample data not found: %SAMPLE_FILE%
)

echo.
echo [INFO] Starting development server on port %PORT%...

REM Check if port is already in use
netstat -an | findstr ":%PORT% " >nul
if %errorlevel% equ 0 (
    echo [WARN] Port %PORT% is already in use.
    echo [INFO] Attempting to free the port...
    
    REM Try to find and kill process using the port
    for /f "tokens=5" %%a in ('netstat -aon ^| findstr ":%PORT% "') do (
        set PID=%%a
        echo [INFO] Killing process %PID% using port %PORT%...
        taskkill /PID !PID! /F >nul 2>&1
    )
    
    timeout /t 2 >nul
)

REM Start the server
echo [INFO] 🚀 Starting HTTP server...

REM Start server in background
start "AI Workflow Builder Server" cmd /c "python -m http.server %PORT% > server.log 2>&1"

REM Wait for server to start
timeout /t 3 >nul

REM Check if server is running
curl -s http://localhost:%PORT% >nul 2>&1
if %errorlevel% equ 0 (
    echo [INFO] ✅ Server is running at http://localhost:%PORT%
) else (
    echo [ERROR] ❌ Failed to start server
    echo.
    echo [INFO] Trying alternative method...
    start cmd /k "python -m http.server %PORT%"
    timeout /t 5 >nul
)

echo.
echo 🎯 Quick Start Guide
echo =====================
echo.
echo 📱 Access Points:
echo    • Main System: http://localhost:%PORT%/%MAIN_FILE%
echo    • Test Suite:   http://localhost:%PORT%/%TEST_FILE%
echo.
echo 🧪 Testing Workflow:
echo    1. Open the main system in your browser
echo    2. Drag nodes: PDF Reader → Text Splitter → AI Provider
echo    3. Connect nodes (output → input ports)
echo    4. Upload %SAMPLE_FILE% to PDF Reader
echo    5. Add OpenAI API key to AI Provider
echo    6. Click 'Execute Workflow'
echo.
echo 🤖 Local AI Setup (Optional):
echo    • Install Ollama: https://ollama.ai
echo    • Start Ollama: ollama serve
echo    • In AI Provider: Select 'Ollama (Local)'
echo.
echo ⚡ Commands:
echo    • Start:     %0 start
echo    • Stop:      %0 stop
echo    • Restart:   %0 restart
echo    • Status:    %0 status
echo.

REM Try to open browser
echo [INFO] Attempting to open browser...
start http://localhost:%PORT%/%MAIN_FILE%

echo.
echo 🎉 Setup complete! Happy coding!
echo.
pause