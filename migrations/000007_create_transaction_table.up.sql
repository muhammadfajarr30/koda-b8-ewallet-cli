CREATE TABLE "transaction" (
    "transaction_id" SERIAL PRIMARY KEY,
    "sender_wallet_id" INT,
    "receiver_wallet_id" INT,
    "transaction_type_id" INT NOT NULL,
    "amount" DECIMAL(15,2) NOT NULL,
    "status" VARCHAR(20) DEFAULT 'pending',
    "created_at" TIMESTAMP DEFAULT NOW(),
    CONSTRAINT fk_sender FOREIGN KEY ("sender_wallet_id") REFERENCES "wallet"("wallet_id"),
    CONSTRAINT fk_receiver FOREIGN KEY ("receiver_wallet_id") REFERENCES "wallet"("wallet_id"),
    CONSTRAINT fk_transaction_type FOREIGN KEY ("transaction_type_id") REFERENCES "transaction_type"("transaction_type_id")
);
