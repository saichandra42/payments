# Payments implementation

Course: [Build a Production-Grade Payments Backend in Go](https://www.fiston.dev/learn/build-a-production-grade-payments-backend-in-go/type-safe-sql-with-sqlc-pgx)

Source repository: [dev-marker/payments](https://github.com/dev-marker/payments)

## Database migrations

Install the [golang-migrate CLI](https://github.com/golang-migrate/migrate/tree/master/cmd/migrate), then run migrations against one of the environments below.

### Local PostgreSQL

Start PostgreSQL and the other local services:

```bash
docker compose up -d
```

Apply all wallet migrations:

```bash
migrate -path db/wallet/migrations \
  -database "postgresql://paymentsuser:postgres@localhost:5432/payments?sslmode=disable" \
  up
```

### AWS RDS with IAM authentication

Set the RDS hostname and AWS region, then generate a short-lived database password:

```bash
export RDS_HOST="<rds-hostname>"
export AWS_REGION="<aws-region>"

export PGPASSWORD="$(aws rds generate-db-auth-token \
  --hostname "$RDS_HOST" \
  --port 5432 \
  --username postgres \
  --region "$AWS_REGION")"
```

Apply all wallet migrations:

```bash
migrate -path db/wallet/migrations \
  -database "postgresql://postgres@${RDS_HOST}:5432/payments?sslmode=require" \
  up
```

The migration tool uses `PGPASSWORD` as the password for the RDS connection.

### Create a migration

Replace `migration_name` with a short, descriptive name:

```bash
migrate create \
  -ext sql \
  -dir db/wallet/migrations \
  -seq migration_name
```