# Investment Portfolio Analysis Using SQL

## 1. Project Overview

This project focuses on building and analysing a relational database
for investment portfolio management using SQLite.

The database contains information about investment funds, securities,
market prices, fund holdings, trade transactions, and cash positions.

SQL queries are used to analyse portfolio performance, calculate
market values, understand sector exposure, rank securities, and
perform data quality checks.

The project uses fictional sample data for demonstration purposes.

## 2. Business Objective

The objective of this project is to demonstrate how SQL can support
investment portfolio data management and analysis.

The project aims to:

- Organise fund, security, holdings, transaction, and cash position data.
- Calculate the market value of securities held by different funds.
- Analyse portfolio value across investment funds.
- Evaluate sector-wise portfolio exposure.
- Calculate sector allocation percentages.
- Rank securities based on their market value within each fund.
- Identify data quality issues such as duplicate transactions,
  missing values, invalid records, and reconciliation differences.

## 3. Database Architecture

The database is organised into six main tables:

| Table | Purpose |
|---|---|
| Funds | Stores fund details such as name, ticker, type, and benchmark. |
| Securities | Stores information about individual securities, including ticker, asset class, sector, and ISIN. |
| Market Prices | Stores security prices on specific dates. |
| Fund Holdings | Records the quantity of each security held by a fund. |
| Trade Transactions | Records BUY and SELL transactions, including quantity and trade price. |
| Cash Positions | Stores cash balances held by each fund in different currencies. |

### Relationships

- Each fund can have multiple holdings.
- Each security can appear in multiple funds.
- Each security can have multiple market price records across different dates.
- Funds can have multiple trade transactions.
- Funds can maintain cash positions in different currencies.

Primary keys uniquely identify records, while foreign keys connect related tables.

## 4. Tools and Technologies

- **SQLite3:** Relational database management system used to create and manage the database.
- **SQL:** Used to query, analyse, and validate investment portfolio data.
- **Visual Studio Code:** Used to write, edit, and execute SQL scripts.
- **Git and GitHub:** Intended for version control and project sharing.

## 5. SQL Concepts Used

The project applies the following SQL concepts:

| SQL Concept | Application in the Project |
|---|---|
| CREATE TABLE | Creating the database tables. |
| INSERT INTO | Adding sample investment data. |
| PRIMARY KEY | Uniquely identifying records. |
| FOREIGN KEY | Establishing relationships between tables. |
| WHERE | Filtering records based on conditions. |
| ORDER BY | Sorting query results. |
| GROUP BY | Grouping data by funds and sectors. |
| JOIN | Combining information from multiple tables. |
| LEFT JOIN | Identifying unmatched records. |
| Aggregate Functions | Using SUM and COUNT for analysis. |
| Subqueries | Calculating portfolio allocation percentages. |
| Common Table Expressions (CTEs) | Structuring complex analytical queries. |
| Window Functions | Ranking securities within individual funds using ROW_NUMBER(). |
| CASE WHEN | Calculating net BUY and SELL quantities. |
| COALESCE | Handling NULL values in reconciliation. |
| Data Validation | Identifying duplicates, missing values, and invalid records. |


## 6. Investment Portfolio Analysis

The project uses SQL queries to perform the following investment analyses:

### 6.1 Market Value of Individual Holdings
Calculated the market value of each security using:

Market Value = Quantity Held × Closing Price

### 6.2 Total Portfolio Value by Fund
Aggregated the market value of securities to calculate the total investment value of each fund.

### 6.3 Sector-Wise Exposure
Analysed how much of the combined fund holdings was invested in different sectors.

### 6.4 Sector Allocation Percentage
Calculated each sector's percentage contribution to the combined portfolio value.

### 6.5 Security Ranking
Used the ROW_NUMBER() window function to rank securities by market value within each fund.

### 6.6 Top Two Holdings
Used Common Table Expressions (CTEs) and window functions to identify the two largest holdings in each fund.


### Key Findings

- Combined portfolio market value: $2,768,250.
- Technology represented 83.53% of the combined holdings value.
- Consumer Discretionary represented 9.75%.
- Communication Services represented 6.72%.
- The project identified the top two securities by market value within each fund.

## 7. Data Quality Checks

Data quality checks were performed to identify inconsistencies and potential errors in the investment database.

The following checks were implemented:

| Check | Purpose |
|---|---|
| Duplicate Transactions | Identifies duplicate trade records. |
| Missing Values | Checks for NULL values in important transaction fields. |
| Invalid Financial Values | Identifies zero or negative quantities and trade prices. |
| Referential Integrity | Identifies holdings linked to missing funds or securities. |
| Missing Market Prices | Identifies holdings without a matching market price for the holding date. |
| Position Reconciliation | Compares recorded holding quantities with net BUY and SELL transaction quantities. |

### Reconciliation Note

The sample database contains incomplete transaction history. Therefore, differences between recorded holdings and net transaction quantities are expected.

In a real investment operations environment, reconciliation must also consider opening balances, corporate actions, and transaction timing.

## 8. Project Limitations

- The project uses fictional sample investment data.
- The database contains a limited number of funds and securities.
- Market prices are static sample values rather than live market feeds.
- Transaction history is incomplete and does not represent the complete lifecycle of each holding.
- Portfolio values are calculated using the available sample market prices.
- The project uses SQLite for learning and demonstration purposes.

## 9. Project Structure

Investment_Portfolio_SQL_Project/
│
├── investment_portfolio.db
├── 01_create_tables.sql
├── 02_insert_data.sql
├── 03_basic_analysis.sql
├── 04_advanced_analysis.sql
├── 05_data_quality_checks.sql
└── README.md

### File Descriptions

- `investment_portfolio.db` – SQLite database containing all six tables.
- `01_create_tables.sql` – Creates the database tables and relationships.
- `02_insert_data.sql` – Inserts sample investment data.
- `03_basic_analysis.sql` – Performs basic portfolio analysis.
- `04_advanced_analysis.sql` – Performs advanced analysis using CTEs and window functions.
- `05_data_quality_checks.sql` – Runs data validation and reconciliation checks.
- `README.md` – Documents the project.

## 10. How to Run the Project

### Prerequisites

- SQLite3 installed.
- Visual Studio Code (or another SQL editor).

### Execution Steps

1. Open the project folder in Visual Studio Code.
2. Open the integrated terminal.
3. Navigate to the project directory.
4. Run the following commands in sequence:

```bash
sqlite3 investment_portfolio.db < 01_create_tables.sql

sqlite3 investment_portfolio.db < 02_insert_data.sql

sqlite3 investment_portfolio.db < 03_basic_analysis.sql

sqlite3 investment_portfolio.db < 04_advanced_analysis.sql

sqlite3 investment_portfolio.db < 05_data_quality_checks.sql