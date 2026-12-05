
FROM python:3.11-slim

WORKDIR /usr/app

RUN apt-get update && \
    apt-get install -y --no-install-recommends git && \
    rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir \
    dbt-postgres \
    pandas \
    sqlalchemy \
    psycopg2-binary

CMD ["tail", "-f", "/dev/null"]
