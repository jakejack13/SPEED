# check=error=true

FROM python:3.15.3-slim

COPY --from=ghcr.io/astral-sh/uv:0.11.32 /uv /usr/local/bin/uv

WORKDIR /app

ENV UV_LINK_MODE=copy \
    UV_PYTHON_DOWNLOADS=never \
    PATH="/app/.venv/bin:$PATH"

COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-install-project

COPY . .
RUN uv run --frozen mypy --strict app.py utils/ \
 && uv run --frozen pylint app.py utils/ \
 && uv run --frozen black --check app.py utils/

EXPOSE 5002

LABEL org.opencontainers.image.source=https://github.com/jakejack13/speed
LABEL org.opencontainers.image.description="optimizer image"

CMD ["flask", "run", "--host=0.0.0.0", "--port=5002"]
