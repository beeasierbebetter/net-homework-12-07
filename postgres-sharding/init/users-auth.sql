CREATE TABLE users_auth (
    user_id        BIGINT PRIMARY KEY,
    password_hash  VARCHAR(255) NOT NULL,
    phone          VARCHAR(30)
);

INSERT INTO users_auth (
    user_id,
    password_hash,
    phone
)
VALUES
    (1, 'hash_ivan_demo', '+79990000001'),
    (2, 'hash_anna_demo', '+79990000002'),
    (3, 'hash_petr_demo', '+79990000003');
