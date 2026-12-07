## Payments implementation

Github repo of the source - https://github.com/dev-marker/payments

### DB Migrations

```
export RDSHOST=""

export PGPASSWORD=$(aws rds generate-db-auth-token \
  --hostname $RDSHOST \
  --port 5432 \
  --username postgres \
  --region us-east-2)

migrate -path db/wallet/migrations \
  -database "postgres://postgres@${RDSHOST}:5432/postgres?sslmode=require" \
  up
````