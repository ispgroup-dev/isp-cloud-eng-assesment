FROM python:3.12-slim

WORKDIR /app

# Intentionally insecure fake secrets for assessment purposes only
ENV AWS_ACCESS_KEY_ID="AKIAIOSFODNN7EXAMPLE"
ENV AWS_SECRET_ACCESS_KEY="wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"
ENV DATABASE_PASSWORD="SuperSecretPassword123!"
ENV API_TOKEN="ghp_FAKEfakeFAKEfakeFAKEfakeFAKEfakeFAKE12"

COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

COPY app/pyproject.toml app/uv.lock ./

RUN uv sync --frozen --no-dev

COPY app/ .

EXPOSE 5000

CMD ["uv", "run", "python", "app.py"]
