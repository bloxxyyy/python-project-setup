from fastapi import FastAPI
from common.utils import get_greeting

app = FastAPI()

@app.get("/")
async def read_root():
    return {"message": "Welcome to the API!", "greeting_from_lib": get_greeting()}

@app.get("/health")
async def health_check():
    return {"status": "ok"}
