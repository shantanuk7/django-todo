# ---- Base image ----
FROM python:3.11-slim

# Disable Python buffering
ENV PYTHONUNBUFFERED=1

# Create working directory
WORKDIR /app

# Install system packages (needed by Django + SQLite)
RUN apt-get update && apt-get install -y \
    build-essential \
    sqlite3 \
    && apt-get clean

# Copy requirement files first for caching
COPY requirements.txt .

# Install Python packages
RUN pip install --no-cache-dir -r requirements.txt

# Copy project files
COPY . .

# Expose port for Gunicorn
EXPOSE 8000

# Run migrations + start server
CMD ["bash", "-c", "python manage.py migrate && gunicorn myproject.wsgi:application --bind 0.0.0.0:8000"]
