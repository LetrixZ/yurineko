# YuriNeko

Requirements:
- Node v14 for Manga and Light Novel sites
- Node v16 for the services and APIs
- MariaDB 10, PostgreSQL 16 and a MongoDB database. Already provided in Docker Compose.

Important to check the `.env` files for every project.

## Manga API

Port `8080`

### Database

Port `13306`

1. Start database: `docker compose up manga-api-db -d`
2. Restore database: `mysql --host=127.0.0.1 --port=13306 --user=yurineko --password=yurineko --database=yurimanga < manga-api-dump.sql`
3. Restore procedures: `mysql --host=127.0.0.1 --port=13306 --user=root --password=yurineko --database=yurimanga < procedures.sql`

Structure and procedures only: `yurineko.sql`

Dumped with: `mariadb-dump --host=127.0.0.1 --port=13306 --user=root --password=yurineko --no-data -R yurimanga > yurineko.sql`

### Server

1. Install dependenicies: `yarn`
2. Start server: `yarn start`

## Storage

Port `4000`

1. Install dependenicies: `yarn`
2. Start server: `yarn start`

You can pass the variable `PROXY_PRODUCTION=1` to `yarn start` to download images from `storage.yurineko.moe` when they are not found in local storage.

## Comment

Port `3300`

1. Install dependenicies: `yarn`
2. Build site: `yarn build`

## Notification

Port `50055`

### Database

Port `15432`

1. Start database: `docker compose up notification-db -d`
2. Restore database: `psql -h 127.0.0.1 -p 15432 -U yurineko_notification -d yurineko_notification -1 -f ../notification-dump.sql`

Structure only: `notification.sql`

Dumped with: `pg_dump -h 127.0.0.1 -p 15432 -U yurineko_notification -d yurineko_notification -s -c -f notification.sql`

### Server

1. Install dependenicies: `yarn`
2. Start server: `yarn start`

## Gateway

Port `4500`

1. Install dependenicies: `yarn`
2. Start server: `yarn start`

## Admin

Port `3100`

1. Install dependenicies: `yarn`
2. Build app: `yarn build`
3. Start server: `yarn start`

## Push

Port `50056`

### Database

Port `27017`

1. Start database: `docker compose up push-db -d`
2. Restore database:

## Auth

Port `50051`

1. Install dependenicies: `yarn`
2. Start server: `yarn start`

## User

Port `50052`

1. Install dependenicies: `yarn`
2. Start server: `yarn start`

## User Preference

Port `50053`

1. Install dependenicies: `yarn`
2. Start server: `yarn start`

## Manga

Port `3000`

1. Install dependenicies: `yarn`
2. Build site: `yarn build`
3. Start server: `yarn start`

## Light Novel

Port `3001`

1. Install dependenicies: `yarn`
2. Build site: `yarn build`
3. Start server: `yarn start`
