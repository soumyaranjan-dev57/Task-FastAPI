@echo off
echo ========================================
echo    Task Manager - Installation Script
echo ========================================
echo.

:: Install Backend Dependencies
echo [1/2] Installing Backend Dependencies...
echo ----------------------------------------
cd Backend
pip install -r requirements.txt
if %errorlevel% neq 0 (
    echo ERROR: Failed to install backend dependencies
    pause
    exit /b 1
)
echo Backend dependencies installed successfully!
echo.

:: Install Frontend Dependencies
echo [2/2] Installing Frontend Dependencies...
echo ----------------------------------------
cd ../Frontend
call npm install
if %errorlevel% neq 0 (
    echo ERROR: Failed to install frontend dependencies
    pause
    exit /b 1
)
echo Frontend dependencies installed successfully!
echo.

cd ..
echo ========================================
echo    Installation Complete!
echo ========================================
echo.
echo Make sure PostgreSQL is running and create a database named 'taskmanager'
echo Update Backend/.env with your database credentials if needed.
echo.
echo Run 'run.bat' to start the application.
echo.
pause
