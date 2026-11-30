SELECT
    f.Fund_Name,

    SUM(h.Quantity * p.Closing_Price) AS Total_Protfolio_Value
FROM Fund_Holdings h

JOIN Funds f
    ON h.Fund_ID = f.Fund_ID

JOIN Market_Price p
    ON h.Security_ID = p.Security_ID
    AND h.Holding_Date = p.Price_Date

GROUP BY 
f.Fund_ID,
f.Fund_Name

ORDER BY Total_Protfolio_Value DESC;

SELECT 
    s.Sector,

    SUM(h.Quantity * p.Closing_Price) AS Total_Sector_Value

FROM Fund_Holdings h

JOIN Securities s
    ON h.Security_ID = s.Security_ID

JOIN Market_Price p
    ON h.Security_ID = p.Security_ID
    AND h.Holding_Date = p.Price_Date

GROUP BY
s.Sector

ORDER BY Total_Sector_Value DESC;


SELECT
    s.Sector,
    SUM(h.Quantity * p.Closing_Price) AS Sector_Value,
    ROUND(
        SUM(h.Quantity * p.Closing_Price) * 100.0 /
        (SELECT SUM(h2.Quantity * p2.Closing_Price)
         FROM Fund_Holdings h2
         JOIN Market_Price p2
           ON h2.Security_ID = p2.Security_ID
          AND h2.Holding_Date = p2.Price_Date),
        2
    ) AS Allocation_percentage
FROM Fund_Holdings h
JOIN Securities s
  ON h.Security_ID = s.Security_ID
JOIN Market_Price p
  ON h.Security_ID = p.Security_ID
 AND h.Holding_Date = p.Price_Date
GROUP BY s.Sector
ORDER BY Allocation_percentage DESC;


SELECT 
    Fund_Name,
    Security_Name,
    Market_Value,

    ROW_NUMBER() OVER(
        PARTITION BY Fund_Name
        ORDER BY Market_Value DESC
    ) AS Security_Rank
FROM (
    SELECT
        f.Fund_Name,
        s.Security_Name,

        SUM(h.Quantity * p.Closing_Price) 
            AS Market_Value
    FROM Fund_Holdings h
    JOIN Funds f
        ON h.Fund_ID = f.Fund_ID
    JOIN Securities s
        ON h.Security_ID = s.Security_ID
    JOIN Market_Price p
        ON h.Security_ID = p.Security_ID
         AND h.Holding_Date = p.Price_Date
    GROUP BY 
        f.Fund_ID,
        f.Fund_Name,
        s.Security_ID,
        s.Security_Name
)
order by 
    Fund_Name,
    Security_Rank;


-- QUERY 5: Top 2 Holdings in Each Fund

WITH FundSecurityValues AS (

    SELECT
        f.Fund_Name,
        s.Security_Name,
        SUM(h.Quantity * p.Closing_Price) AS Market_Value

    FROM Fund_Holdings h

    JOIN Funds f
        ON h.Fund_ID = f.Fund_ID

    JOIN Securities s
        ON h.Security_ID = s.Security_ID

    JOIN Market_Price p
        ON h.Security_ID = p.Security_ID
        AND h.Holding_Date = p.Price_Date

    GROUP BY
        f.Fund_ID,
        f.Fund_Name,
        s.Security_ID,
        s.Security_Name
),

Ranked_Holdings AS (

    SELECT
        Fund_Name,
        Security_Name,
        Market_Value,

        ROW_NUMBER() OVER (
            PARTITION BY Fund_Name
            ORDER BY Market_Value DESC
        ) AS Security_Rank

    FROM FundSecurityValues
)

SELECT
    Fund_Name,
    Security_Name,
    Market_Value,
    Security_Rank

FROM Ranked_Holdings

WHERE Security_Rank <= 2

ORDER BY Fund_Name, Security_Rank;
