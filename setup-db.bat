@echo off
echo ========================================
echo    Task Manager - Database Setup
echo ========================================
echo.
echo This script will create the 'taskmanager' database in PostgreSQL.
echo Make sure PostgreSQL is installed and running.
echo.

set /p PGUSER=Enter PostgreSQL username (default: postgres): 
if "%PGUSER%"=="" set PGUSER=postgres

set /p PGPASSWORD=Enter PostgreSQL password: 

echo.
echo Creating database 'taskmanager'...
psql -U %PGUSER% -c "CREATE DATABASE taskmanager;"

if %errorlevel% neq 0 (
    echo.
    echo Note: If the database already exists, you can ignore the error above.
) else (
    echo Database created successfully!
)

echo.
echo ========================================
echo    Database Setup Complete!
echo ========================================
echo.
echo Update Backend/.env if your credentials are different:
echo DATABASE_URL=postgresql://%PGUSER%:YOUR_PASSWORD@localhost:5432/taskmanager
echo.
pause
