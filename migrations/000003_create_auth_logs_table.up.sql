CREATE TABLE "auth_logs" (
    "id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "user_id" BIGINT NOT NULL,
    "action" VARCHAR(32) NOT NULL,
    "status" VARCHAR(32) NOT NULL,
    "created_at" TIMESTAMP DEFAULT NOW(),

    FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE CASCADE
);