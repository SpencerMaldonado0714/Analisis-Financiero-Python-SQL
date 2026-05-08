-- Create users table
CREATE TABLE users (
    "id" INTEGER PRIMARY KEY AUTOINCREMENT,
    "name" TEXT NOT NULL,
    "email" TEXT NOT NULL UNIQUE
);

-- Create portfolios table
CREATE TABLE portfolios (
    "id" INTEGER PRIMARY KEY AUTOINCREMENT,
    "user_id" INTEGER NOT NULL,
    "name" TEXT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Create assets table
CREATE TABLE assets (
    "id" INTEGER PRIMARY KEY AUTOINCREMENT,
    "ticker" TEXT NOT NULL UNIQUE,
    "name" TEXT NOT NULL,
    "asset_type" TEXT CHECK(asset_type IN ('stock', 'bond', 'etf', 'crypto')),
    "currency" TEXT NOT NULL
);

-- Create transactions table
CREATE TABLE transactions (
    "id" INTEGER PRIMARY KEY AUTOINCREMENT,
    "portfolio_id" INTEGER NOT NULL,
    "asset_id" INTEGER NOT NULL,
    "date" DATE NOT NULL,
    "type" TEXT CHECK(type IN ('buy', 'sell')) NOT NULL,
    "quantity" INTEGER NOT NULL CHECK(quantity > 0),
    "price" NUMERIC(10, 2) NOT NULL CHECK(price > 0),
    FOREIGN KEY (portfolio_id) REFERENCES portfolios(id),
    FOREIGN KEY (asset_id) REFERENCES assets(id)
);

-- Create market prices table
CREATE TABLE market_prices (
    "id" INTEGER PRIMARY KEY AUTOINCREMENT,
    "asset_id" INTEGER NOT NULL,
    "date" DATE NOT NULL,
    "closing_price" NUMERIC(10, 2) NOT NULL CHECK(closing_price > 0),
    FOREIGN KEY (asset_id) REFERENCES assets(id),
    UNIQUE (asset_id, date)
);

-- Indexes for faster lookups
CREATE INDEX idx_market_prices_asset_date ON market_prices(asset_id, date);
CREATE INDEX idx_transactions_portfolio ON transactions(portfolio_id);
CREATE INDEX idx_transactions_asset ON transactions(asset_id);

-- Example View: Current portfolio value per portfolio
CREATE VIEW current_portfolio_values AS
SELECT
    p.id AS portfolio_id,
    p.name AS portfolio_name,
    u.name AS user_name,
    SUM(CASE t.type
        WHEN 'buy' THEN t.quantity
        WHEN 'sell' THEN -t.quantity
    END * mp.closing_price) AS current_value
FROM portfolios p
JOIN users u ON p.user_id = u.id
JOIN transactions t ON t.portfolio_id = p.id
JOIN (
    SELECT asset_id, MAX(date) AS latest_date
    FROM market_prices
    GROUP BY asset_id
) latest ON latest.asset_id = t.asset_id
JOIN market_prices mp ON mp.asset_id = latest.asset_id AND mp.date = latest.latest_date
GROUP BY p.id, p.name, u.name;



