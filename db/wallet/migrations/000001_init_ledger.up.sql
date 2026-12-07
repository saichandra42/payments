BEGIN;

CREATE TYPE entry_direction AS ENUM ('debit', 'credit');

CREATE TABLE accounts (
    id  uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    owner_id uuid,
    name text NOT NULL,
    currency text NOT NULL,
    normal_balance entry_direction NOT NULL,
    created_at timestamptz NOT NULL DEFAULT NOW()
);

COMMIT;
