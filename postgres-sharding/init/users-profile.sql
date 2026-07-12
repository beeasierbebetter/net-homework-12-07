CREATE TABLE users_profile (
    user_id     BIGINT PRIMARY KEY,
    username    VARCHAR(100) NOT NULL,
    email       VARCHAR(150) NOT NULL UNIQUE,
    created_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users_profile (
    user_id,
    username,
    email
)
VALUES
    (1, 'ivan_petrov', 'ivan@example.com'),
    (2, 'anna_smirnova', 'anna@example.com'),
    (3, 'petr_sidorov', 'petr@example.com');
