## Payments implementation

Course URL - https://www.fiston.dev/learn/build-a-production-grade-payments-backend-in-go/type-safe-sql-with-sqlc-pgx
Github repo of the source - https://github.com/dev-marker/payments

### DB Migrations

```
export LOCALDBSTRING="postgresql://paymentsuser:postgres@localhost:5432/payments"
export RDSHOST=""

export PGPASSWORD=$(aws rds generate-db-auth-token \
  --hostname $RDSHOST \
  --port 5432 \
  --username postgres \
  --region us-east-2)

migrate -path db/wallet/migrations \
  -database "postgres://postgres@${RDSHOST}:5432/postgres?sslmode=require" \
  up

migrate -path db/wallet/migrations -database "${DBSTRING}?sslmode=disable" up  
````

#### Create new migrations using -
```
migrate create -ext sql -dir db/wallet/migrations -seq init_ledger_2
```