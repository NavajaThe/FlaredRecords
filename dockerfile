#dockerfile
FROM --platform=$BUILDPLATFORM debian:bookworm-slim AS build-env
RUN apt-get update && apt-get install -y curl git unzip xz-utils libglu1-mesa && rm -rf /var/lib/apt/lists/*
RUN git clone https://github.com/flutter/flutter.git -b 3.38.5 /usr/local/flutter
ENV PATH="/usr/local/flutter/bin:/usr/local/flutter/bin/cache/dart-sdk/bin:${PATH}"
RUN flutter config --enable-web
WORKDIR /app
COPY ./Flutter/flared_records/pubspec.* ./
RUN flutter pub get
COPY ./Flutter/flared_records .
RUN flutter build web --release --wasm --base-href / --pwa-strategy=none


FROM alpine:latest

ARG TARGETARCH
ARG TARGETVARIANT
ARG PB_VERSION=0.35.0 

RUN apk add --no-cache unzip ca-certificates libc6-compat libstdc++ wget

RUN case "${TARGETARCH}" in \
    "amd64") PB_ARCH="linux_amd64" ;; \
    "arm64") PB_ARCH="linux_arm64" ;; \
    "arm") \
        if [ "${TARGETVARIANT}" = "v7" ]; then PB_ARCH="linux_armv7"; \
        else PB_ARCH="linux_arm"; fi ;; \
    *) echo "Arquitectura no soportada: ${TARGETARCH}"; exit 1 ;; \
    esac && \
    wget https://github.com/pocketbase/pocketbase/releases/download/v${PB_VERSION}/pocketbase_${PB_VERSION}_${PB_ARCH}.zip -O /tmp/pb.zip && \
    unzip /tmp/pb.zip -d /pb/ && rm /tmp/pb.zip

COPY --from=build-env /app/build/web /pb/pb_public

COPY ./nginx.conf /pb/nginx.conf
COPY ./PocketBase/dev_darwin_arm64/pb_data /pb/pb_data
COPY ./PocketBase/dev_darwin_arm64/pb_migrations /pb/pb_migrations
COPY ./PocketBase/dev_darwin_arm64/pb_hooks /pb/pb_hooks

EXPOSE 8080
CMD ["/pb/pocketbase", "serve", \
    "--http=0.0.0.0:8080", \
    "--dir=/pb/pb_data", \
    "--publicDir=/pb/pb_public", \
    "--migrationsDir=/pb/pb_migrations", \
    "--hooksDir=/pb/pb_hooks"]