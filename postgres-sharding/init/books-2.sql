CREATE TABLE books (
    book_id   BIGINT PRIMARY KEY,
    title     VARCHAR(255) NOT NULL,
    author    VARCHAR(255) NOT NULL,
    category  VARCHAR(100) NOT NULL,
    price     NUMERIC(10,2) NOT NULL CHECK (price >= 0),

    CONSTRAINT books_shard_2_range
        CHECK (book_id >= 1000000)
);

INSERT INTO books (
    book_id,
    title,
    author,
    category,
    price
)
VALUES
    (1000000, 'PostgreSQL Administration', 'Simon Riggs', 'IT', 4700.00),
    (1000001, 'Designing Data-Intensive Applications', 'Martin Kleppmann', 'IT', 5200.00),
    (1000002, 'Linux Bible', 'Christopher Negus', 'Linux', 3900.00);
