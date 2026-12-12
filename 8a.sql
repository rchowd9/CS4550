SELECT DISTINCT C.cid, C.cname
FROM Customer C
JOIN Buys B ON C.cid = B.cid
WHERE B.pid IN (
    SELECT pid
    FROM Buys
    WHERE cid = 1
);
