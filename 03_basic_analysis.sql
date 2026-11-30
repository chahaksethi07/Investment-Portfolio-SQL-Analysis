SELECT 
f.Fund_Name,
s.Security_Name,
h.Quantity,
p.Closing_Price,
p.Closing_Price * h.Quantity AS Market_Value

FROM Fund_Holdings h

JOIN Funds f 
    ON h.Fund_ID = f.Fund_ID

JOIN Securities s
    ON h.Security_ID = s.Security_ID

JOIN Market_Price p
    ON h.Security_ID = p.Security_ID
    AND h.Holding_Date = p.Price_Date

ORDER BY Market_Value DESC;
