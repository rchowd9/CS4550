WITH Totals AS (
    SELECT cid, COUNT(pid) AS total
    FROM Buys
    GROUP BY cid
),
Common AS (
    SELECT B1.cid AS cid1,
           B2.cid AS cid2,
           COUNT(*) AS common
    FROM Buys B1
    JOIN Buys B2
      ON B1.pid = B2.pid
     AND B1.cid < B2.cid
    GROUP BY B1.cid, B2.cid
)
SELECT X.cid1, X.cid2,
       CAST(X.common AS DECIMAL) /
       (T1.total + T2.total) AS similarity
FROM Common X
JOIN Totals T1 ON X.cid1 = T1.cid
JOIN Totals T2 ON X.cid2 = T2.cid;
