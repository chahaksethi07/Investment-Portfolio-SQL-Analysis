INSERT INTO Funds VALUES 
(1, 'Invesco QQQ Trust', 'QQQ', 'ETF', 'NASDAQ-100', 'USD'),
(2, 'S&P 500 ETF', 'SPY', 'ETF', 'S&P 500', 'USD'),
(3, 'Technology Growth Fund', 'TGF', 'Mutual Fund', 'NASDAQ-100', 'USD');

INSERT INTO Securities 
(Security_ID, Security_Name, Ticker, Asset_Class, Sector, Currency, ISIN) VALUES
(101, 'Apple Inc.', 'AAPL', 'Equity', 'Technology', 'USD', 'US0378331005'),
(102, 'Microsoft Corp.', 'MSFT', 'Equity', 'Technology', 'USD', 'US5949181045'),
(103, 'NVIDIA Corp.', 'NVDA', 'Equity', 'Technology', 'USD', 'US6541061040'),
(104, 'Amazon.com Inc. ', 'AMZN', 'Equity', 'Consumer Discretionary', 'USD', 'US0231351067'),
(105, 'Alphabet Inc. ', 'GOOGL', 'Equity', 'Communication Services', 'USD', 'US02079K3059');

INSERT INTO Market_Price VALUES
(1, 101, '2026-11-27', 278.50),
(2, 102, '2026-11-27', 512.00),
(3, 103, '2026-11-27', 185.00),
(4, 104, '2026-11-27', 225.00),
(5, 105, '2026-11-27', 310.00);

INSERT INTO Fund_Holdings VALUES
(1, 1, 101, '2026-11-27', 1000),
(2, 1, 102, '2026-11-27', 800),
(3, 1, 103, '2026-11-27', 1200),
(4, 1, 104, '2026-11-27', 500),
(5, 1, 105, '2026-11-27', 600),
(6, 2, 101, '2026-11-27', 1500),
(7, 2, 102, '2026-11-27', 1200),
(8, 3, 103, '2026-11-27', 2000),
(9, 3, 104, '2026-11-27', 700);

INSERT INTO Trade_Transactions Values
(1, 1, 101, '2026-11-25', 'BUY', 1000, 275.00),
(2, 1, 102, '2026-11-25', 'BUY', 800, 505.00),
(3, 1, 103, '2026-11-26', 'BUY', 1200, 180.00),
(4, 2, 101, '2026-11-26', 'BUY', 1500, 276.00),
(5, 2, 102, '2026-11-27', 'SELL', 100, 225.00);

INSERT INTO Cash_Positions VALUES
(1, 1, '2026-11-27', 'USD', 500000),
(2, 2, '2026-11-27', 'USD', 750000),
(3, 3, '2026-11-27', 'USD', 250000);
