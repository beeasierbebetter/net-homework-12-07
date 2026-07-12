CREATE TABLE books (
    book_id   BIGINT PRIMARY KEY,
    title     VARCHAR(255) NOT NULL,
    author    VARCHAR(255) NOT NULL,
    category  VARCHAR(100) NOT NULL,
    price     NUMERIC(10,2) NOT NULL CHECK (price >= 0),

    CONSTRAINT books_shard_1_range
        CHECK (book_id >= 1 AND book_id < 1000000)
);

INSERT INTO books (
    book_id,
    title,
    author,
    category,
    price
)
VALUES
    (1, 'Clean Code', 'Robert Martin', 'IT', 3200.00),
    (2, 'Database System Concepts', 'Silberschatz', 'IT', 4100.00),
    (3, 'The Pragmatic Programmer', 'Andrew Hunt', 'IT', 3500.00);
