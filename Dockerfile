# Use an official Python base image
FROM python:3.13-slim

# Set environment variables so Python runs in unbuffered mode (better logs) 
# and doesn't write .pyc files
ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1
ENV UV_LINK_MODE=copy
ENV PATH="/root/.cargo/bin:${PATH}"
ENV PATH="/root/.local/bin:${PATH}"

# Set working directory inside container
WORKDIR /app

COPY ubuntu-deps.txt pyproject.toml .

# Install system dependencies for Django + psycopg2 (PostgreSQL driver)
RUN apt-get update && xargs apt-get install -y < ubuntu-deps.txt && rm -rf /var/lib/apt/lists/*

# Install uv
RUN curl -LsSf https://astral.sh/uv/install.sh | sh

# Install Python dependencies
# RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of your application code
COPY . .

# Expose the default Django port
EXPOSE 8000

# Default command to run the Django dev server
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]

