# Python Playground Project

Welcome to the Python Playground Project! This repository serves as a monorepo for exploring modern Python development practices, including `uv` for dependency management, `hatchling` for packaging, FastAPI for API development, and containerization with Docker or Podman.

This project is structured as a monorepo, containing multiple independent Python packages within `apps` and `libs`.

## Table of Contents

- [Introduction](#introduction)
- [Getting Started](#getting-started)
  - [Prerequisites](#prerequisites)
  - [Running the Project](#running-the-project)
  - [Development Environment Setup](#development-environment-setup)
- [Project Structure](#project-structure)
- [Development](#development)
  - [Running Tests](#running-tests)
  - [Linting and Formatting](#linting-and-formatting)

## Introduction

The primary goal of this project is to provide a robust and reproducible setup for building Python applications and libraries within a single repository. It leverages `uv`'s workspace features to manage inter-package dependencies efficiently and uses containers for a consistent development and deployment environment.

## Getting Started

Follow these steps to get the project up and running on your local machine.

### Prerequisites

Before you begin, ensure you have the following installed:

- **Docker Desktop** or **Podman and Podman Compose**: For containerization and local development.

    - [Install Docker](https://docs.docker.com/get-docker/)
    - [Install Podman](https://podman.io/docs/installation) and [Podman Compose](https://github.com/containers/podman-compose#installation)

- **uv**: For Python dependency management. It's recommended to install this globally.
    `pip install uv`

### Running the Project

The easiest way to start the entire project, including the API service, is using Docker Compose or Podman Compose:

1. **Clone the repository:**
    `git clone https://github.com/your-username/python-playground-project.git` (Replace with your actual repo URL)
    `cd python-playground-project`

2. **Build and start the services:**
    This command will build the Docker image (if not already built or if changes are detected in the `Dockerfile`) and start the `api` service. The `--build` flag ensures your image is up-to-date.
    `docker-compose up --build`
    (or `podman-compose up --build` if using Podman)

3. **Access the API:**
    Once the `api` service is running, you can access it in your browser or with `curl` at:

    - **Root endpoint**: `http://localhost:8000/`
    - **Health check**: `http://localhost:8000/health`

    The `api` service includes hot-reloading, so changes to `apps/api/src` or `libs/common/src` will automatically restart the `uvicorn` server inside the container.

### Development Environment Setup

This project uses `uv` to manage Python dependencies, but due to an issue with `uv`'s behavior in this specific environment, we use a dedicated `setup.ps1` script to reliably set up the development environment.

1. **Clone the repository (if you haven't already):**
    `git clone https://github.com/your-username/python-playground-project.git` (Replace with your actual repo URL)
    `cd python-playground-project`

2. **Run the `setup.ps1` script:**
    Open a PowerShell terminal in your project root directory and run the following command:
    `.\setup.ps1`
    This script will:

    - Create a virtual environment using `uv venv`.
    - Install all dependencies (including development tools like `ruff` and `pytest`) using `uv pip install ".[dev]"`.
    - Verify that the key development tools are installed correctly.

3.  **Execute code with uv run!**
    All code is expected to be run, using the command; `uv run <command here>`

4.  **Start the API for testing**
    `docker-compose up --build`

5.  **Lint and test on one terminal; and see auto update running on Docker terminal**
    `uv run ruff check .`
    `uv run pytest`

    This ensures consistency and avoids potential issues with `uv`'s dependency resolution in this specific environment.

## Project Structure

This monorepo is organized as follows:

- `apps/`: Contains standalone applications.
    - `api/`: The FastAPI service exposing various endpoints.
- `libs/`: Contains reusable Python libraries.
    - `common/`: A shared library for common utilities.
- `pyproject.toml`: The root workspace configuration for `uv`.
- `dockerfile`: Defines the Docker/Podman image for the application.
- `docker-compose.yml`: Orchestrates the services for local development using Docker Compose or Podman Compose.
- `setup.ps1`: A PowerShell script to set up the development environment reliably.

## Development

### Running Tests

To run the unit tests, first ensure that you have set up the development environment as described above. Then, open a terminal in your project root directory and run:

`uv run pytest --cov=apps/api --cov=libs/common --cov-report=term-missing --cov-report=xml --no-cov-on-fail`

### Linting and Formatting

This project uses `ruff` for linting and formatting. To check your code for linting issues, run:

`uv run ruff check .`

To automatically fix most linting issues and format your code, run:

`uv run ruff check . --fix`
`uv run ruff format .`
