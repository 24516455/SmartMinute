from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.routers import audio, auth, health, meetings, permissions, roles, tasks, users

app = FastAPI(title="SmartMinute API")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:5173", "http://127.0.0.1:5173"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(health.router, prefix="/api")
app.include_router(auth.router, prefix="/api")
app.include_router(meetings.router, prefix="/api")
app.include_router(tasks.router, prefix="/api")
app.include_router(roles.router, prefix="/api")
app.include_router(permissions.router, prefix="/api")
app.include_router(users.router, prefix="/api")
app.include_router(audio.router, prefix="/api")
