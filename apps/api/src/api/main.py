from fastapi import FastAPI

from common.utils import get_greeting

app = FastAPI()


@app.get("/")
async def read_root():
    """Read the root endpoint and return a welcome message.

    This endpoint also demonstrates fetching a greeting from the common library.
    """
    return {"message": "Welcome to the API!", "greeting_from_lib": get_greeting()}


@app.get("/health")
async def health_check():
    """Perform a health check of the API service."""
    return {"status": "ok"}
