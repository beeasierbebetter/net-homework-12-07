CREATE EXTENSION IF NOT EXISTS postgres_fdw;

CREATE TABLE stores (
    store_id  BIGINT PRIMARY KEY,
    name      VARCHAR(150) NOT NULL,
    city      VARCHAR(100) NOT NULL,
    address   VARCHAR(255) NOT NULL
);

INSERT INTO stores (
    store_id,
    name,
    city,
    address
)
VALUES
    (1, 'Book Center', 'Moscow', 'Lenina street, 1'),
    (2, 'Read More', 'Saint Petersburg', 'Nevsky prospect, 10'),
    (3, 'DevOps Books', 'Voronezh', 'Revolutsii prospect, 25');

CREATE SERVER users_profile_server
    FOREIGN DATA WRAPPER postgres_fdw
    OPTIONS (
        host 'users-profile-db',
        port '5432',
        dbname 'users_profile'
    );

CREATE USER MAPPING FOR postgres
    SERVER users_profile_server
    OPTIONS (
        user 'postgres',
        password 'postgres'
    );

CREATE FOREIGN TABLE users_profile_fdw (
    user_id     BIGINT,
    username    VARCHAR(100),
    email       VARCHAR(150),
    created_at  TIMESTAMP
)
SERVER users_profile_server
OPTIONS (
    schema_name 'public',
    table_name 'users_profile'
);

CREATE SERVER users_auth_server
    FOREIGN DATA WRAPPER postgres_fdw
    OPTIONS (
        host 'users-auth-db',
        port '5432',
        dbname 'users_auth'
    );

CREATE USER MAPPING FOR postgres
    SERVER users_auth_server
    OPTIONS (
        user 'postgres',
        password 'postgres'
    );

CREATE FOREIGN TABLE users_auth_fdw (
    user_id        BIGINT,
    password_hash  VARCHAR(255),
    phone          VARCHAR(30)
)
SERVER users_auth_server
OPTIONS (
    schema_name 'public',
    table_name 'users_auth'
);

CREATE VIEW users_full AS
SELECT
    p.user_id,
    p.username,
    p.email,
    a.password_hash,
    a.phone,
    p.created_at
FROM users_profile_fdw AS p
JOIN users_auth_fdw AS a
    ON a.user_id = p.user_id;

CREATE SERVER books_shard_1_server
    FOREIGN DATA WRAPPER postgres_fdw
    OPTIONS (
        host 'books-shard-1',
        port '5432',
        dbname 'books'
    );

CREATE USER MAPPING FOR postgres
    SERVER books_shard_1_server
    OPTIONS (
        user 'postgres',
        password 'postgres'
    );

CREATE FOREIGN TABLE books_shard_1_fdw (
    book_id   BIGINT,
    title     VARCHAR(255),
    author    VARCHAR(255),
    category  VARCHAR(100),
    price     NUMERIC(10,2)
)
SERVER books_shard_1_server
OPTIONS (
    schema_name 'public',
    table_name 'books'
);

CREATE SERVER books_shard_2_server
    FOREIGN DATA WRAPPER postgres_fdw
    OPTIONS (
        host 'books-shard-2',
        port '5432',
        dbname 'books'
    );

CREATE USER MAPPING FOR postgres
    SERVER books_shard_2_server
    OPTIONS (
        user 'postgres',
        password 'postgres'
    );

CREATE FOREIGN TABLE books_shard_2_fdw (
    book_id   BIGINT,
    title     VARCHAR(255),
    author    VARCHAR(255),
    category  VARCHAR(100),
    price     NUMERIC(10,2)
)
SERVER books_shard_2_server
OPTIONS (
    schema_name 'public',
    table_name 'books'
);

CREATE VIEW books_all AS
SELECT
    book_id,
    title,
    author,
    category,
    price,
    'shard_1'::TEXT AS shard_name
FROM books_shard_1_fdw

UNION ALL

SELECT
    book_id,
    title,
    author,
    category,
    price,
    'shard_2'::TEXT AS shard_name
FROM books_shard_2_fdw;
