SELECT C.cname
FROM Customer C
WHERE NOT EXISTS (
    SELECT P.pid
    FROM Product P
    WHERE P.manufacture = 'XYZ'
    AND NOT EXISTS (
        SELECT *
        FROM Buys B
        WHERE B.cid = C.cid
        AND B.pid = P.pid
    )
);
