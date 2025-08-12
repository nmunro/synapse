# justfile

# Build the Django Docker image using uv as the package manager
build:
    @docker build -t synapse .

start:
    @docker run -d --name synapse -p 8000:8000 -it --rm -v "$PWD":/app -w /app synapse uv run uvicorn synapse.asgi:application --host 0.0.0.0 --port 8000 --reload


stop:
    @docker stop synapse || true

restart: stop start

logs:
    @docker logs -f synapse

shell:
    @docker run -it --rm -v "$PWD":/app -w /app synapse /bin/bash

repl:
    @docker run -it --rm -v "$PWD":/app -w /app synapse uv run python manage.py shell

lock:
    @docker run --rm -v "$PWD":/app -w /app synapse uv lock

migrations:
    @docker run --rm -v "$PWD":/app -w /app synapse uv run python manage.py makemigrations

migrate:
    @docker run --rm -v "$PWD":/app -w /app synapse uv run python manage.py migrate
