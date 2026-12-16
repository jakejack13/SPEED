# check=error=true

FROM python:3.15.3-slim

RUN apt update \
 && DEBIAN_FRONTEND=noninteractive \
    apt install --assume-yes --no-install-recommends \
      docker-compose \
      docker.io \
      libatomic1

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

EXPOSE 5001

LABEL org.opencontainers.image.source=https://github.com/jakejack13/speed
LABEL org.opencontainers.image.description="first image"

CMD ["flask", "run", "--host=0.0.0.0", "--port=5001"]
