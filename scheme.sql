CREATE TABLE trades (
    id SERIAL PRIMARY KEY,
    user_address VARCHAR(100),
    symbol VARCHAR(20),
    entry_price NUMERIC,
    exit_price NUMERIC,
    profit_loss NUMERIC,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE prices (
    id SERIAL PRIMARY KEY,
    symbol VARCHAR(20),
    price NUMERIC,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
