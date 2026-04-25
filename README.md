# Python Playground Project

Welcome to the Python Playground Project! This repository serves as a monorepo for exploring modern Python development practices, including `uv` for dependency management, `hatchling` for packaging, FastAPI for API development, and containerization with Docker or Podman.

This project is structured as a monorepo, containing multiple independent Python packages within `apps` and `libs`.

## Table of Contents

- [Introduction](#introduction)
- [Getting Started](#getting-started)
  - [Prerequisites](#prerequisites)
  - [Running the Project](#running-the-project)
- [Project Structure](#project-structure)
- [Development](#development)
  - [Dependency Management](#dependency-management)
  - [Running Tests](#running-tests) (Placeholder)

## Introduction

The primary goal of this project is to provide a robust and reproducible setup for building Python applications and libraries within a single repository. It leverages `uv`'s workspace features to manage inter-package dependencies efficiently and uses containers for a consistent development and deployment environment.

## Getting Started

Follow these steps to get the project up and running on your local machine.

### Prerequisites

Before you begin, ensure you have one of the following containerization tools installed:

- **Docker Desktop**: Includes Docker Engine and Docker Compose.
  [Install Docker](https://docs.docker.com/get-docker/)
- **OR Podman and Podman Compose**:
  [Install Podman](https://podman.io/docs/installation)
  [Install Podman Compose](https://github.com/containers/podman-compose#installation)

### Running the Project

The easiest way to start the entire project, including the API service, is using either Docker Compose or Podman Compose.

**Using Docker Compose:**

1.  **Clone the repository:**
    ```
    git clone https://github.com/your-username/python-playground-project.git # Replace with your actual repo URL
    cd python-playground-project
    ```

2.  **Build and start the services:**
    This command will build the Docker image (if not already built or if changes are detected in the `Dockerfile`) and start the `api` service. The `--build` flag ensures your image is up-to-date.
    ```
    docker-compose up --build
    ```

**Alternatively, using Podman Compose:**

1.  **Clone the repository:**
    ```
    git clone https://github.com/your-username/python-playground-project.git # Replace with your actual repo URL
    cd python-playground-project
    ```

2.  **Build and start the services:**
    This command works similarly to Docker Compose, building the image and starting the `api` service.
    ```
    podman-compose up --build
    ```

You will see logs from the `api` service in your terminal.

3.  **Access the API:**
    Once the `api` service is running, you can access it in your browser or with `curl` at:
    -   **Root endpoint**: `http://localhost:8000/`
    -   **Health check**: `http://localhost:8000/health`

    The `api` service includes hot-reloading due to the `volumes` configuration in `docker-compose.yml`, so changes to `apps/api/src` or `libs/common/src` will automatically restart the `uvicorn` server inside the container.

## Project Structure

This monorepo is organized as follows:

-   `apps/`: Contains standalone applications.
    -   `api/`: The FastAPI service exposing various endpoints.
-   `libs/`: Contains reusable Python libraries.
    -   `common/`: A shared library for common utilities.
-   `pyproject.toml`: The root workspace configuration for `uv`.
-   `dockerfile`: Defines the Docker/Podman image for the application.
-   `docker-compose.yml`: Orchestrates the services for local development using Docker Compose or Podman Compose.

## Development

### Dependency Management

This project uses `uv` for fast and robust dependency management across the workspace.

-   **Install `uv` locally (optional, but recommended for local dev outside containers):**
    ```
    pip install uv
    ```
-   **Synchronize workspace dependencies:**
    To install all dependencies for all workspace members in a shared virtual environment:
    ```
    uv sync
    ```
-   **Add a new dependency to a package (e.g., `api`):**
    ```
    cd apps/api
    uv add <package-name>
    ```
    Then, navigate back to the root and run `uv sync` to update the lock file and install.

### Running Tests (Placeholder)

Currently, there are no tests configured. As the project evolves, this section will be updated with commands to run tests for individual packages or the entire workspace.
