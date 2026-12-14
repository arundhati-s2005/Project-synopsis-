FROM python:3.13-slim

# 1. Patch OS-level vulnerabilities
RUN apt-get update \
    && apt-get upgrade -y --no-install-recommends \
    && rm -rf /var/lib/apt/lists/*

# 2. Remove vulnerable bundled wheels in Python's ensurepip directory
RUN rm -rf /usr/local/lib/python3.13/ensurepip/_bundled/*.whl

WORKDIR /app

COPY requirements.txt .

# 3. Install dependencies and pinned patched Python packages
RUN pip install --no-cache-dir --upgrade pip==26.2.2 setuptools==80.9.0 urllib3==2.8.0 msgpack==1.2.4 \
    && pip install --no-cache-dir -r requirements.txt

COPY app.py .

ENV VERSION=1
EXPOSE 8000
USER 1000

CMD ["python", "app.py"]
