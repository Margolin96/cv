FROM alpine:3.22

ARG TYPST_VERSION=0.14.2

RUN apk add --no-cache nginx curl tar xz \
    && mkdir -p /usr/share/nginx/html \
    && curl -fsSL \
      "https://github.com/typst/typst/releases/download/v${TYPST_VERSION}/typst-x86_64-unknown-linux-musl.tar.xz" \
      -o /tmp/typst.tar.xz \
    && tar -xJf /tmp/typst.tar.xz -C /tmp \
    && cp /tmp/typst-x86_64-unknown-linux-musl/typst /usr/local/bin/typst \
    && rm -rf /tmp/typst*

WORKDIR /app

COPY app.json ./app.json
COPY cv/ ./cv/
COPY fonts/ ./fonts/
COPY nginx.conf /etc/nginx/http.d/default.conf

RUN typst compile \
      --font-path fonts \
      cv/main.typ \
      /usr/share/nginx/html/cv.pdf \
    && rm -rf /app/cv /app/fonts

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
