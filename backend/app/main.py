from fastapi import FastAPI
from sqlalchemy import text

from app.database import Base, engine
from app.routers import employees

# Convenient for the local learning project. We will introduce Alembic migrations
# before treating the database deployment as production-ready.
Base.metadata.create_all(bind=engine)

app = FastAPI(
    title="Employee Management API",
    description="REST API for managing employee records",
    version="1.0.0",
)
app.include_router(employees.router)


@app.get("/", tags=["Health"])
def root():
    return {"message": "Employee Management API is running"}


@app.get("/health", tags=["Health"])
def health():
    with engine.connect() as connection:
        connection.execute(text("SELECT 1"))
    return {"status": "healthy", "database": "connected"}
