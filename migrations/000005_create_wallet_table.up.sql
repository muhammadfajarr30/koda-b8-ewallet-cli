CREATE TABLE "wallet" (
    "wallet_id" SERIAL PRIMARY KEY,
    "user_id" INT NOT NULL UNIQUE,
    "name" VARCHAR(100) NOT NULL,
    "balance" DECIMAL(15,2) DEFAULT 0,
    "created_at" TIMESTAMP DEFAULT NOW(),
    "updated_at" TIMESTAMP DEFAULT NOW(),
    CONSTRAINT fk_wallet_user FOREIGN KEY ("user_id") REFERENCES "users"("id")
);