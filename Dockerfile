FROM python:3.13-slim

RUN apt-get update \
    && apt-get upgrade -y --no-install-recommends \
    && rm -rf /var/lib/apt/lists/* \
    && rm -rf /usr/local/lib/python3.13/ensurepip/_bundled/*.whl

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir --upgrade pip==26.2.2 setuptools==80.9.0 urllib3==2.8.0 msgpack==1.2.4 \
    && pip install --no-cache-dir -r requirements.txt

COPY app.py .

ENV VERSION=1
EXPOSE 8000
USER 1000

CMD ["python", "app.py"]
