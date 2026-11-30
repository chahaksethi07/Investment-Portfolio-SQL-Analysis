CREATE TABLE IF NOT EXISTS Funds(
    Fund_ID INTEGER PRIMARY KEY,
    Fund_Name TEXT NOT NULL,
    Fund_Ticker TEXT UNIQUE,
    Fund_Type TEXT,
    Benchmark TEXT,
    Base_Currency TEXT DEFAULT 'USD'
    );

CREATE TABLE IF NOT EXISTS Securities(
    Security_ID INTEGER PRIMARY KEY,
    Security_Name TEXT NOT NULL,
    Ticker TEXT NOT NULL UNIQUE,
    Asset_Class TEXT NOT NULL,
    Sector TEXT,
    Currency TEXT DEFAULT 'USD',
    ISIN TEXT UNIQUE
);

Create table if not exists Market_Price(
    Price_ID INTEGER PRIMARY KEY,
    Security_ID INTEGER NOT NULL,
    Price_Date DATE NOT NULL,
    Closing_Price REAL NOT NULL CHECK (Closing_Price >= 0),
    FOREIGN KEY (Security_ID) REFERENCES Securities(Security_ID),
    UNIQUE (Security_ID, Price_Date)
);

CREATE TABLE IF NOT EXISTS Fund_Holdings(
    Holding_ID INTEGER PRIMARY KEY,
    Fund_ID INTEGER NOT NULL,
    Security_ID INTEGER NOT NULL,
    Holding_Date DATE NOT NULL,
    Quantity REAL NOT NULL CHECK (Quantity >= 0),
    FOREIGN KEY (Fund_ID) REFERENCES Funds(Fund_ID),
    FOREIGN KEY (Security_ID) REFERENCES Securities(Security_ID),
    UNIQUE (Fund_ID, Security_ID, Holding_Date)
);

CREATE TABLE IF NOT EXISTS Trade_Transactions(
    Trade_ID INTEGER PRIMARY KEY,
    Fund_ID INTEGER NOT NULL,
    Security_ID INTEGER NOT NULL,
    Trade_Date TEXT NOT NULL,
    Trade_Type TEXT NOT NULL
    CHECK (Trade_Type IN ('BUY', 'SELL')),
    Quantity REAL NOT NULL CHECK (Quantity >= 0),
    Trade_Price REAL NOT NULL CHECK (Trade_Price >= 0),
    FOREIGN KEY (Fund_ID) References Funds(Fund_ID),
    FOREIGN KEY (Security_ID) references Securities(Security_ID)
);

CREATE TABLE IF NOT EXISTS Cash_Positions(
    Cash_ID INTEGER PRIMARY KEY,
    Fund_ID INTEGER NOT NULL,
    Position_Date TEXT NOT NULL,
    Currency TEXT NOT NULL,
    Cash_Balance REAL NOT NULL,
    FOREIGN KEY (Fund_ID) REFERENCES Funds(Fund_ID),
    UNIQUE (Fund_ID, Position_Date, Currency)
);
PRAGMA foreign_keys = ON;
