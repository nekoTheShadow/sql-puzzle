WITH RECURSIVE
Numbers(x) AS (
    SELECT 1
  UNION ALL
    SELECT x + 1 FROM Numbers WHERE x < 99
)
SELECT N1.x
FROM Numbers N1
WHERE N1.x > 1 
AND NOT EXISTS (
  SELECT *
  FROM Numbers N2
  WHERE 1 < N2.x AND N2.x < N1.x
  AND MOD(N1.x, N2.x) = 0
)