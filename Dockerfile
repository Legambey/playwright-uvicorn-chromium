FROM python:3.12-slim

MAINTAINER Pterodactyl Software, <support@pterodactyl.io>

RUN apt-get update && apt-get install -y --no-install-recommends \
    curl ca-certificates git bash sqlite3 fontconfig \
    libnss3 libatk1.0-0 libatk-bridge2.0-0 libcups2 \
    libx11-xcb1 libxcomposite1 libxdamage1 libxrandr2 libgbm1 \
    libasound2 libpangocairo-1.0-0 libxkbcommon0 libxfixes3 \
    wget ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir playwright uvicorn fastapi

RUN adduser --disabled-password --home /home/container container

RUN mkdir -p /opt/playwright && chown -R container:container /opt/playwright
ENV PLAYWRIGHT_BROWSERS_PATH=/opt/playwright

USER container
ENV USER=container HOME=/home/container
WORKDIR /home/container

RUN playwright install chromium

COPY ./entrypoint.sh /entrypoint.sh

CMD ["/bin/bash", "/entrypoint.sh"]
