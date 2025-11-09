from fastapi import FastAPI

app = FastAPI(title="FastAPI Calculator", version="1.0.0")

@app.get("/")
def read_root():
    return {"message": "FastAPI Calculator with PostgreSQL"}

@app.get("/health")
def health_check():
    return {"status": "healthy"}
