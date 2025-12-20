# Task Manager Application

A full-stack task management application built with FastAPI (Python) backend and React + Vite frontend.

## Features

- ✅ Create, list, update, and delete tasks
- ✅ Create and manage employees
- ✅ Onboard employees
- ✅ Assign tasks to onboarded employees
- ✅ Task priority levels (Low, Medium, High)
- ✅ Task status tracking (Pending, In Progress, Completed)
- ✅ Beautiful UI with Tailwind CSS

## Prerequisites

- Python 3.8+
- Node.js 16+
- PostgreSQL 12+

## Quick Start

### 1. Setup Database

Option A: Run the database setup script:

```bash
setup-db.bat
```

Option B: Manually create the database:

```sql
CREATE DATABASE taskmanager;
```

### 2. Configure Database Connection

Edit `Backend/.env` with your PostgreSQL credentials:

```
DATABASE_URL=postgresql://postgres:your_password@localhost:5432/taskmanager
```

### 3. Install Dependencies

```bash
install.bat
```

Or manually:

```bash
# Backend
cd Backend
pip install -r requirements.txt

# Frontend
cd Frontend
npm install
```

### 4. Run the Application

```bash
run.bat
```

Or manually:

```bash
# Terminal 1 - Backend
cd Backend
python main.py

# Terminal 2 - Frontend
cd Frontend
npm run dev
```

## Access the Application

- **Frontend**: http://localhost:5173
- **Backend API**: http://localhost:8000
- **API Documentation**: http://localhost:8000/docs

## API Endpoints

### Employees

| Method | Endpoint                    | Description         |
| ------ | --------------------------- | ------------------- |
| GET    | /api/employees              | List all employees  |
| POST   | /api/employees              | Create new employee |
| GET    | /api/employees/{id}         | Get employee by ID  |
| PUT    | /api/employees/{id}         | Update employee     |
| DELETE | /api/employees/{id}         | Delete employee     |
| POST   | /api/employees/{id}/onboard | Onboard employee    |

### Tasks

| Method | Endpoint               | Description             |
| ------ | ---------------------- | ----------------------- |
| GET    | /api/tasks             | List all tasks          |
| POST   | /api/tasks             | Create new task         |
| GET    | /api/tasks/{id}        | Get task by ID          |
| PUT    | /api/tasks/{id}        | Update task             |
| DELETE | /api/tasks/{id}        | Delete task             |
| POST   | /api/tasks/{id}/assign | Assign task to employee |

## Tech Stack

### Backend

- FastAPI - Modern Python web framework
- SQLAlchemy - SQL toolkit and ORM
- PostgreSQL - Database
- Pydantic - Data validation

### Frontend

- React 18 - UI library
- Vite - Build tool
- Tailwind CSS - Styling

## Project Structure

```
Task-FastAPI/
├── Backend/
│   ├── main.py          # FastAPI application
│   ├── database.py      # Database configuration
│   ├── models.py        # SQLAlchemy models
│   ├── schemas.py       # Pydantic schemas
│   ├── requirements.txt # Python dependencies
│   └── .env             # Environment variables
├── Frontend/
│   ├── src/
│   │   ├── App.jsx      # Main React component
│   │   ├── main.jsx     # Entry point
│   │   └── index.css    # Tailwind imports
│   ├── package.json     # Node dependencies
│   └── vite.config.js   # Vite configuration
├── install.bat          # Installation script
├── run.bat              # Run script
├── setup-db.bat         # Database setup script
└── README.md            # This file
```

## License

MIT
