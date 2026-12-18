# Delivery Service

This project is about managing couriers and deliveries using MySQL.

## Technologies
- MySQL
- SQL
- Docker
- Git

## Database

The database name is `delivery_service`.

It contains two tables:

**couriers:** contains courier information.

**deliveries:** contains delivery information and is connected to the couriers table using `courier_id`.

## What I did

- Created the database and tables.
- Added couriers and deliveries.
- Updated and deleted delivery records.
- Created queries to search and filter deliveries.
- Added queries to calculate statistics.

## Files

- `delivery_service.sql`
- `requetes.sql`
- `schema_erd.md`

## How to Run

1. Start Docker Desktop.
2. Start the MySQL container.
3. Connect to MySQL:

```bash
docker exec -it delivery-mysql mysql -u root -p