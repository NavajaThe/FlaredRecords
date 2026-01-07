# FlaredRecords

FlaredRecords is a self-hosted DNS record management dashboard. The frontend is built with Flutter (Web) and the backend uses PocketBase. It provides a simple UI to manage DNS records, providers, and logs — with i18n (internationalization) and dark mode support.

## Key Features
- Manage DNS records and providers from a web dashboard
- PocketBase backend with migrations and hooks
- Flutter Web frontend (PWA-ready)
- Docker Compose for easy deployment
- Support for dark mode and localization

## Quickstart (Docker Compose)
The fastest way to try FlaredRecords locally is with Docker Compose. This will start PocketBase, the Flutter web app (served by Nginx), and any required volumes.

Prerequisites:
- Docker
- Docker Compose
- docker-compose.yml

Start services:

```bash
docker compose up -d
```

Open the dashboard in your browser:

```
http://localhost:8089
```

## Build From Source
If you prefer to build images locally (or modify the frontend), follow these steps.

1) Build Flutter web app

```bash
cd Flutter/flared_records
flutter build web --release --base-href / --pwa-strategy=none
```

2) Build Docker image (from the project root)

```bash
docker build -t flared-records:latest .
```

3) Run the image locally

```bash
docker run -d \
	-p 8080:8080 \
	-v $(pwd)/pb_data:/pb/pb_data \
	--name flared-records \
	flared-records:latest
```

## Local Development (no Docker)

Backend — PocketBase

1. Start PocketBase (choose the binary that matches your platform under PocketBase/)

```bash
cd PocketBase/dev_darwin_arm64
./pocketbase serve
```

PocketBase Admin UI:

```
http://127.0.0.1:8090/_/
```

Frontend — Flutter

1. Run the Flutter app for web development

```bash
cd Flutter/flared_records
flutter run -d chrome
```

Notes:
- When running PocketBase locally, the Flutter app should be configured to point at `http://127.0.0.1:8090` (or update the base URL in the app config).

## Project Structure

- `Flutter/` — Flutter project for the web dashboard (source, builds, assets)
	- `flared_records/` — main Flutter app
- `PocketBase/` — PocketBase binaries, `pb_hooks`, and `pb_migrations` used to initialise the database
- `dockerfile` — multi-stage Docker build for the application
- `docker-compose.yml` — starts PocketBase, the web app, and reverse proxy (Nginx)
- `nginx.conf` — Nginx configuration used by the docker compose setup

## Configuration & Persistence
- Database and storage data for PocketBase are stored in `pb_data/` (volume in docker-compose). Keep backups of this directory.
- Migrations are in `PocketBase/pb_migrations` and hooks in `PocketBase/pb_hooks`.

## Troubleshooting
- Check container logs:

```bash
docker compose logs -f
```

## Contributing
- Feel free to fork it and add whatever you want.

## License
This project is licensed under the GNU General Public License v3.0. See the `LICENSE` file for details.