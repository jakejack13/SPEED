# check=error=true

FROM python:3.15.3-slim

# libatomic1 is required by the Node runtime that Pyright downloads
RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive \
    apt-get install --assume-yes --no-install-recommends \
      libatomic1 \
 && rm -rf /var/lib/apt/lists/*

COPY --from=ghcr.io/astral-sh/uv:0.11.32 /uv /usr/local/bin/uv

WORKDIR /app

ENV UV_LINK_MODE=copy \
    UV_PYTHON_DOWNLOADS=never \
    PATH="/app/.venv/bin:$PATH"

COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-install-project

COPY . .
RUN uv run --frozen ruff check app.py utils/ \
 && uv run --frozen ruff format --check app.py utils/ \
 && uv run --frozen pyright

EXPOSE 5002

LABEL org.opencontainers.image.source=https://github.com/jakejack13/speed
LABEL org.opencontainers.image.description="optimizer image"

CMD ["flask", "run", "--host=0.0.0.0", "--port=5002"]
