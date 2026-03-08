WITH RECURSIVE
Numbers(x) AS (
    SELECT 1
  UNION ALL
    SELECT x + 1 FROM Numbers WHERE x < 99
)
SELECT N1.x, SUM(N2.x)
FROM Numbers N1
JOIN Numbers N2 ON N1.x > N2.x AND MOD(N1.x, N2.x) = 0
GROUP BY N1.x
HAVING N1.x = SUM(N2.x)