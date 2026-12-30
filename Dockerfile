FROM node:26

RUN --mount=type=tmpfs,target=/var/cache/apt/archives apt-get update \
    && apt-get install -y --no-install-recommends tini \
    && rm -rf /var/lib/apt/lists/*

RUN npm install -g json-server@0.17.4

WORKDIR /data
VOLUME /data

EXPOSE 8080
ENTRYPOINT ["/usr/bin/tini", "--", "json-server", "-p", "8080", "--host", "0.0.0.0", "--watch", "db.json"]
