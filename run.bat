@echo off
echo ========================================
echo    Task Manager - Starting Application
echo ========================================
echo.

:: Start Backend Server in new window
echo Starting Backend Server (FastAPI)...
start "Task Manager - Backend" cmd /k "cd Backend && python main.py"

:: Wait a moment for backend to start
timeout /t 3 /nobreak > nul

:: Start Frontend Server in new window
echo Starting Frontend Server (Vite + React)...
start "Task Manager - Frontend" cmd /k "cd Frontend && npm run dev"

echo.
echo ========================================
echo    Servers Started!
echo ========================================
echo.
echo Backend:  http://localhost:8000
echo Frontend: http://localhost:5173
echo API Docs: http://localhost:8000/docs
echo.
echo Close the terminal windows to stop the servers.
echo.
pause
