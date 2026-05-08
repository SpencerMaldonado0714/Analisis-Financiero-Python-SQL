# Design Document

By RANDALL S. MALDONADO ARANCIBIA

Video overview: <[https://youtu.be/wvK-3Gwpcrc]>

## Scope

In this section you should answer the following questions:

* What is the purpose of your database?

The purpose of this project is to build a relational database that allows users to track their investment portfolios.
The system enables users to register, create one or more portfolios, and log transactions involving financial assets such as stocks, ETFs, and bonds. It also allows tracking of current and historical asset prices and computing the real-time value of each portfolio.

* Which people, places, things, etc. are you including in the scope of your database?

People: Users (individual investors) who manage portfolios.
Things: Investment portfolios, financial assets (stocks, ETFs, bonds), transactions (buy/sell), market prices (daily closing).
Places: Not directly applicable; we assume global financial markets with currency tracking.

* Which people, places, things, etc. are *outside* the scope of your database?

Financial advisors, brokers, institutions.
Real-time market feeds or live trading APIs.
Detailed geographic information, tax zones, or exchange specifics.
Complex financial instruments (options, futures, derivatives).

## Functional Requirements

In this section you should answer the following questions:

* What should a user be able to do with your database?

Register and manage their account.
Create and manage investment portfolios.
Record buy/sell transactions for assets.
Track current and historical prices of assets.
View real-time portfolio value based on latest prices.
Query transaction history and asset holdings.

* What's beyond the scope of what a user should be able to do with your database?

Execute live trades.
Track real-time pricing or intra-day movements.
Compute tax implications or capital gains.
Simulate future market projections or apply machine learning.

## Representation

This data is being represented by an ER Diagram and using tables in SQLite

![DIAGRAM](Diagram.jpg)


### Entities

In this section you should answer the following questions:

* Which entities will you choose to represent in your database?

The following five entities are represented in the Portfolio Tracker database:

- Users: individuals who manage investment portfolios.
- Portfolios: groupings of financial assets owned by a user.
- Assets: financial instruments like stocks, ETFs, and bonds.
- Transactions: records of buy/sell actions performed by users.
- Market Prices: daily closing prices of financial assets.

* What attributes will those entities have?

1. 'Users':

id (INTEGER, Primary Key)
name (TEXT)
email (TEXT, Unique)

2. Portfolios:

id (INTEGER, Primary Key)
user_id (INTEGER, Foreign Key to users)
name (TEXT)

3. Assets:

id (INTEGER, Primary Key)
ticker (TEXT, Unique)
name (TEXT)
asset_type (TEXT, e.g., 'stock', 'etf', 'bond')
currency (TEXT, e.g., 'USD')

4. Transactions:

id (INTEGER, Primary Key)
portfolio_id (INTEGER, Foreign Key)
asset_id (INTEGER, Foreign Key)
date (DATE)
type (TEXT, must be 'buy' or 'sell')
quantity (INTEGER, must be positive)
price (NUMERIC, must be positive)

5. Market Prices:

id (INTEGER, Primary Key)
asset_id (INTEGER, Foreign Key)
date (DATE)
closing_price (NUMERIC, must be positive)

* Why did you choose the types you did?

INTEGER for primary and foreign keys to optimize indexing and joins.
TEXT for flexible string attributes such as names, types, currencies.
DATE to store and compare dates efficiently.
NUMERIC for price and closing_price to ensure precision in financial calculations.

* Why did you choose the constraints you did?

PRIMARY KEYS ensure entity uniqueness.
FOREIGN KEYS enforce relational integrity between entities.
UNIQUE constraints prevent duplicate entries (e.g., ticker symbols, emails).
CHECK constraints validate data integrity (e.g., quantity > 0, type IN ('buy', 'sell')).
These constraints guard against invalid or corrupt data, crucial in financial systems where accuracy is essential.

### Relationships

In this section you should include your entity relationship diagram and describe the relationships between the entities in your database.

- A user owns many portfolios.
- Each portfolio includes multiple transactions.
- Each transaction relates to a single asset.
- Each asset has multiple market price records

## Optimizations

In this section you should answer the following questions:

* Which optimizations (e.g., indexes, views) did you create? Why?

- INDEXES: "asset_id", "portfolio_id", "date". This was applied in relevant table to speedup lookups.
- VIEWS: "current_portfolio_values" to compute the value of a portfolio using the latest available prices.


## Limitations

In this section you should answer the following questions:

* What are the limitations of your design?

Real-time data feeds or live trading.
Advanced instruments (options, short positions, leverage).
Complex tax treatment or geographic constraints.

* What might your database not be able to represent very well?

Current portfolio value is based only on the most recent daily prices, not real-time.
Fractional shares or multi-currency conversions are not handled.
