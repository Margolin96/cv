FROM ghcr.io/typst/typst:0.15.1

RUN apk add --no-cache github-cli

WORKDIR /app

COPY cv/ ./cv/
COPY fonts/ ./fonts/
COPY publish.sh ./publish.sh

RUN chmod +x ./publish.sh

ENTRYPOINT ["/bin/sh", "/app/publish.sh"]
