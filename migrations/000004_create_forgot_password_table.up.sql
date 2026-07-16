CREATE TABLE "forgot_password" (
    "id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "user_id" BIGINT NOT NULL,
    "token" VARCHAR(255) NOT NULL UNIQUE,
    "expired_at" TIMESTAMP NOT NULL,
    "used_at" TIMESTAMP,
    "created_at" TIMESTAMP DEFAULT NOW(),

    FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE
);