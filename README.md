# SmartMinute

A simple meeting minutes app with a Python FastAPI backend, a Vite + React + MUI frontend, and MySQL for persistence.

## Project structure

- `backend/` FastAPI app
- `frontend/` Vite + React app

## Features planned for the first version

- Create meeting records
- Save raw meeting notes
- Generate simple minutes
- Manually manage tasks
- View and edit meeting data

## Backend setup

1. Create a virtual environment
2. Install dependencies from `backend/requirements.txt`
3. Copy `backend/.env.example` to `backend/.env`
4. Set your MySQL connection string
5. Run the app with Uvicorn

## Frontend setup

1. Install dependencies in `frontend/`
2. Set the API base URL if needed
3. Run the Vite dev server

## Notes

This repository currently contains the initial scaffold only. The first implementation focuses on the easiest path: manual input, simple summaries, and task editing.
