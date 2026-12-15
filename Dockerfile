FROM python:3.14.11-alpine
WORKDIR /app
COPY . .
RUN pip install uv && uv sync
CMD ["uv", "run", "fastapi", "run"]