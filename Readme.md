# Django Todo App — Docker Setup Guide

## Requirements

* Python 3.10+ (optional if using Docker only)
* Docker installed (Windows, macOS, Ubuntu)
* Optional: Docker Compose

---

## Project Structure

```
myproject/
    manage.py
    myproject/
        settings.py
        urls.py
    todo/
        models.py
        views.py
        urls.py
        templates/
            todo/
                index.html
    requirements.txt
    Dockerfile
```

---

## 1. Local Django Setup (Optional)

### Install dependencies

```
pip install django
```

### Run migrations

```
python manage.py makemigrations
python manage.py migrate
```

### Start development server

```
python manage.py runserver
```

Then open:

```
http://127.0.0.1:8000/
```

---

## 2. Docker Setup

### Build Docker image

```
docker build -t django-todo .
```

### Run container

```
docker run -p 8000:8000 django-todo
```

Open in your browser:

```
http://localhost:8000
```

### Stop container

Identify container ID:

```
docker ps
```

Stop it:

```
docker stop <container_id>
```

---

## 3. Requirements File

Your `requirements.txt` should contain:

```
Django>=4.2
gunicorn
```

---

## 4. Dockerfile

Included at project root:

```dockerfile
FROM python:3.11-slim
ENV PYTHONUNBUFFERED=1
WORKDIR /app
RUN apt-get update && apt-get install -y \
    build-essential \
    sqlite3 \
    && apt-get clean
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
EXPOSE 8000
CMD ["bash", "-c", "python manage.py migrate && gunicorn myproject.wsgi:application --bind 0.0.0.0:8000"]
```

---

## 5. Common Issues & Fixes

### Error: `TemplateDoesNotExist: todo/index.html`

Check structure:

```
todo/templates/todo/index.html
```

Ensure `APP_DIRS=True` in `settings.py`.

### Error: `no such table: todo_todo`

Run migrations:

```
python manage.py makemigrations
python manage.py migrate
```

### Error: `'str' object has no attribute 'trim'`

Replace `.trim()` with `.strip()` in `views.py`.

### Error: `module 'todo.views' has no attribute 'index'`

Ensure `views.py` includes:

```
def index(request):
```

---

## 6. Clean Docker Resources

Remove unused containers, images, and cache:

```
docker system prune -af
```

---

## 7. Optional: Docker Compose

Ask if you want a minimal `docker-compose.yml` added.

---

You now have a fully containerized Django Todo application ready to run on any system with Docker.
