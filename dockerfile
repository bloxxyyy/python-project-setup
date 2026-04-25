FROM python:3.14-slim-bookworm

WORKDIR /app

COPY pyproject.toml .
COPY apps/api/pyproject.toml apps/api/
COPY libs/common/pyproject.toml libs/common/
COPY README.md .
COPY apps/api/README.md apps/api/
COPY libs/common/README.md libs/common/
COPY apps/api/src apps/api/src/
COPY libs/common/src libs/common/src/

RUN pip install uv

RUN uv venv --python 3.14 && \
    uv pip install ".[dev]"
    
EXPOSE 8000

CMD ["/app/.venv/bin/python", "-m", "uvicorn", "api.main:app", "--host", "0.0.0.0", "--port", "8000"]