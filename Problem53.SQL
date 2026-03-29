DROP TABLE IF EXISTS Elements;
CREATE TABLE Elements
(lvl INTEGER NOT NULL,
 color VARCHAR(10),
 length INTEGER,
 width INTEGER,
 hgt INTEGER,
   CONSTRAINT pk_Elements PRIMARY KEY(lvl) );

INSERT INTO Elements (lvl, color, length, width, hgt) VALUES(1, 'RED',    8,    10,    12);
INSERT INTO Elements (lvl, color, length, width, hgt) VALUES(2, NULL,  NULL, NULL,    20);
INSERT INTO Elements (lvl, color, length, width, hgt) VALUES(3, NULL,    9,    82,     25);
INSERT INTO Elements (lvl, color, length, width, hgt) VALUES(4, 'BLUE',        NULL, 67, NULL);
INSERT INTO Elements (lvl, color, length, width, hgt) VALUES(5, 'GRAY',        NULL, NULL, NULL);


-- PotgreSQLではNG
-- SELECT MAX(color_max), MAX(length_max), MAX(width_max), MAX(hgt_max)
-- FROM (
--   SELECT 
--     FIRST_VALUE(color)  IGNORE NULLS OVER (ORDER BY lvl DESC) color_max,
--     FIRST_VALUE(length) IGNORE NULLS OVER (ORDER BY lvl DESC) length_max,
--     FIRST_VALUE(width)  IGNORE NULLS OVER (ORDER BY lvl DESC) width_max,
--     FIRST_VALUE(hgt)    IGNORE NULLS OVER (ORDER BY lvl DESC) hgt_max
--   FROM Elements
--   WINDOW W_ELEMENTS AS (ORDER BY lvl DESC)
-- ) 

-- 自分の回答
WITH RECURSIVE R AS (
    SELECT lvl, color, length, width, hgt FROM Elements WHERE lvl = (SELECT MAX(lvl) FROM Elements)
  UNION ALL
    SELECT
      E.lvl,
      COALESCE(R.color, E.color),
      COALESCE(R.length, E.length),
      COALESCE(R.width, E.width),
      COALESCE(R.hgt, E.hgt)
    FROM R
    JOIN Elements E ON R.lvl - 1 = E.lvl
)
SELECT * FROM R WHERE R.lvl = (SELECT MIN(lvl) FROM Elements);

-- 模範解答
SELECT 
  (SELECT color FROM Elements WHERE lvl = T.lvl_color),
  (SELECT length FROM Elements WHERE lvl = T.lvl_length),
  (SELECT width FROM Elements WHERE lvl = T.lvl_width),
  (SELECT hgt FROM Elements WHERE lvl = T.lvl_hgt)
FROM (
  SELECT 
    MAX(CASE WHEN color IS NOT NULL THEN lvl END) AS lvl_color,
    MAX(CASE WHEN length IS NOT NULL THEN lvl END) AS lvl_length,
    MAX(CASE WHEN width IS NOT NULL THEN lvl END) AS lvl_width,
    MAX(CASE WHEN hgt IS NOT NULL THEN lvl END) AS lvl_hgt
  FROM Elements
) T;