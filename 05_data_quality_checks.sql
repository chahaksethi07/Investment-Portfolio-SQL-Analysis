SELECT 
    Fund_ID,
    Security_ID,
    Trade_Date,
    Trade_Type,
    Quantity,
    Trade_Price,
    COUNT(*) AS Duplicate_Count 

From Trade_Transactions

GROUP BY 
    Fund_ID,
    Security_ID,
    Trade_Date,
    Trade_Type,
    Quantity,
    Trade_Price

HAVING COUNT (*) > 1;


SELECT
    Trade_ID,
    Fund_ID,
    Security_ID,
    Trade_Date,
    Trade_Type,
    Quantity,
    Trade_Price

FROM Trade_Transactions

WHERE
    Fund_ID IS NULL
    OR Security_ID IS NULL
    OR Trade_Date IS NULL
    OR Trade_Type IS NULL
    OR Quantity IS NULL
    OR Trade_Price IS NULL;


SELECT
    Trade_ID,
    Fund_ID,
    Security_ID,
    Trade_Type,
    Quantity,
    Trade_Price

FROM Trade_Transactions

WHERE
    Quantity <= 0
    OR Trade_Price <= 0;


SELECT 
    h.Holding_ID,
    h.Fund_ID,
    h.Security_ID,
    f.Fund_Name,
    s.Security_Name

FROM Fund_Holdings h

LEFT JOIN Funds f
    ON h.Fund_ID = f.Fund_ID

LEFT JOIN Securities s
    ON h.Security_ID = s.Security_ID

WHERE 
    f.Fund_ID IS NULL
    OR s.Security_ID IS NULL;


SELECT
    h.Holding_ID,
    h.Fund_ID,
    h.Security_ID,
    h.Holding_Date,
    h.Quantity,
    p.Price_Date,
    p.Closing_Price

FROM Fund_Holdings h

LEFT JOIN Market_Price p
    ON h.Security_ID = p.Security_ID
    AND h.Holding_Date = p.Price_Date

WHERE p.Price_ID IS NULL;


WITH TRade_Summary AS (
    SELECT 
        Fund_ID,
        Security_ID,

    SUM( 
        CASE
            WHEN Trade_Type = 'BUY' THEN Quantity
            WHEN Trade_Type = 'SELL' THEN -Quantity
            ELSE 0
        END
    ) AS Net_Trade_Quantity

    FROM Trade_Transactions

    Group BY 
        Fund_ID,
        Security_ID
)

SELECT
    h.Fund_ID,
    h.Security_ID,
    h.Quantity AS Holding_Quantity,

    COALESCE(t.Net_Trade_Quantity, 0) AS Net_Trade_Quantity,

    h.Quantity - COALESCE(t.Net_Trade_Quantity, 0) AS Difference 

    FROM Fund_Holdings h

    LEFT JOIN Trade_Summary t
        ON h.Fund_ID = t.Fund_ID
        AND h.Security_ID = t.Security_ID

    WHERE ABS(
        h.Quantity - COALESCE(t.Net_Trade_Quantity, 0) 
) > 0.0001

ORDER BY Difference DESC;