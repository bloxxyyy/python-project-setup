# API Service

This directory contains the FastAPI application that serves as the primary interface for the Python Playground Project. It exposes various HTTP endpoints and consumes functionalities from the `libs/common` library.

## Table of Contents

- [Introduction](#introduction)
- [Features](#features)
- [How to Run](#how-to-run)
- [API Endpoints](#api-endpoints)
- [Dependencies](#dependencies)

## Introduction

The `api` service is a modern web API built with FastAPI. It demonstrates how to build a RESTful service within a `uv` monorepo workspace, leveraging shared libraries. It's designed for local development with hot-reloading enabled via `docker-compose.yml`.

## Features

-   **FastAPI Framework**: High performance and easy-to-use web framework.
-   **Dependency on `common` lib**: Shows how to integrate and use other workspace members.
-   **Health Check Endpoint**: For monitoring service availability.
-   **Hot-reloading**: Changes in `src/api` or `src/common` automatically trigger a server reload during local development.

## How to Run

This API is typically run as part of the main container orchestration setup from the project root.

**Using Docker Compose from the project root directory:**
```
docker-compose up --build
```

**Alternatively, using Podman Compose from the project root directory:**
```
podman-compose up --build
```

Once running, the API will be accessible at `http://localhost:8000`.

## API Endpoints

-   **GET `/`**:
    -   **Description**: A welcome message for the API. It also demonstrates calling a utility function from the `common` library.
    -   **Response Example**:
        ```json
        {
          "message": "Welcome to the API!",
          "greeting_from_lib": "Hello from common lib!"
        }
        ```

-   **GET `/health`**:
    -   **Description**: A simple health check endpoint to determine if the service is operational.
    -   **Response Example**:
        ```json
        {
          "status": "ok"
        }
        ```

## Dependencies

This service depends on the following packages:

-   `common`: A workspace member providing shared utilities.
-   `fastapi`: The web framework used to build the API.
-   `uvicorn`: An ASGI server for running FastAPI.
