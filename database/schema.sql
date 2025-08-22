CREATE TABLE IF NOT EXISTS crypto_prices (
    id SERIAL PRIMARY KEY,
    symbol TEXT NOT NULL,
    price NUMERIC,
    volume_24h NUMERIC,
    ts TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_symbol_ts ON crypto_prices (symbol, ts);