-- Insert a new user
INSERT INTO users (name, email)
VALUES ('Alice Johnson', 'alice@example.com');

-- Insert a portfolio for Alice
INSERT INTO portfolios (user_id, name)
VALUES (1, 'Retirement Fund');

-- Insert new assets
INSERT INTO assets (ticker, name, asset_type, currency)
VALUES
('AAPL', 'Apple Inc.', 'stock', 'USD'),
('GOOGL', 'Alphabet Inc.', 'stock', 'USD'),
('BND', 'Vanguard Total Bond Market ETF', 'etf', 'USD');

-- Insert transactions into the portfolio
INSERT INTO transactions (portfolio_id, asset_id, date, type, quantity, price)
VALUES
(1, 1, '2024-01-10', 'buy', 10, 150.00),
(1, 2, '2024-01-15', 'buy', 5, 2800.00),
(1, 3, '2024-01-20', 'buy', 20, 85.00);

-- Insert historical market prices
INSERT INTO market_prices (asset_id, date, closing_price)
VALUES
(1, '2024-01-31', 155.00),
(2, '2024-01-31', 2900.00),
(3, '2024-01-31', 87.00);

-- Query: View all portfolios with their current value
SELECT * FROM current_portfolio_values;

-- Query: Transaction history for a specific portfolio
SELECT t.date, a.ticker, t.type, t.quantity, t.price FROM transactions t
JOIN assets a ON t.asset_id = a.id
WHERE t.portfolio_id = 1
ORDER BY t.date;

-- Query: Get latest market price for each asset
SELECT
    a.ticker,
    mp.date,
    mp.closing_price
FROM assets a
JOIN (
    SELECT asset_id, MAX(date) AS latest_date
    FROM market_prices
    GROUP BY asset_id
) latest ON latest.asset_id = a.id
JOIN market_prices mp ON mp.asset_id = latest.asset_id AND mp.date = latest.latest_date;

-- Update: Correct a transaction quantity
UPDATE transactions
SET quantity = 15
WHERE id = 1;

-- Delete: Remove an incorrect market price entry
DELETE FROM market_prices
WHERE asset_id = 2 AND date = '2024-01-31';

