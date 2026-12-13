SELECT C.cname
FROM Customer C
WHERE C.cid NOT IN (
    SELECT B.cid
    FROM Buys B
    JOIN Product P ON B.pid = P.pid
    WHERE P.price = (
        SELECT MAX(price)
        FROM Product
    )
);
