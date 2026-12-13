SELECT C.cid, C.cname,
       COALESCE(SUM(P.price), 0) AS total_price
FROM Customer C
LEFT JOIN Buys B ON C.cid = B.cid
LEFT JOIN Product P ON B.pid = P.pid
GROUP BY C.cid, C.cname;
