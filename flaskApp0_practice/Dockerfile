FROM python:3.12-alpine3.22

# Unbuffered output so log lines show up immediately in `docker logs`.
# No .pyc files so the bind-mounted folder isn't littered with root-owned __pycache__.
ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1

WORKDIR /flask_app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

ENTRYPOINT ["./gunicorn_starter.sh"]
