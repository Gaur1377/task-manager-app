from fastapi import FastAPI
from database import engine
import models
from fastapi.middleware.cors import CORSMiddleware
from routes import task_routes


models.Base.metadata.create_all(bind=engine)


app = FastAPI(
    title="Task Management API",
    description="API for managing tasks with dependency support",
    version="1.0.0"
)


app.include_router(task_routes.router)


app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # allow all for development
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.get("/")
def read_root():
    return {"message": "Task Management API is running 🚀"}