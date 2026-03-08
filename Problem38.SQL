DROP TABLE IF EXISTS Elements;
CREATE TABLE Elements
(e INTEGER NOT NULL PRIMARY KEY);

INSERT INTO Elements VALUES (1);
INSERT INTO Elements VALUES (2);
INSERT INTO Elements VALUES (3);
INSERT INTO Elements VALUES (4);
INSERT INTO Elements VALUES (5);

WITH RECURSIVE 
P(vals, tot) AS (
    SELECT ARRAY[e], e FROM Elements
  UNION ALL
    SELECT vals ||  E.e, tot + E.e
    FROM P
    JOIN Elements E ON P.vals[array_upper(P.vals, 1)] < E.e
)
SELECT * FROM P WHERE tot = 7;
