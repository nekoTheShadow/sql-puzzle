DROP TABLE IF EXISTS OrgChartPath;
CREATE TABLE OrgChartPath
 (emp  VARCHAR(32) PRIMARY KEY
    CHECK (REPLACE(emp, '/', '') = emp),
  path VARCHAR(256) NOT NULL,
    UNIQUE (path)); 

INSERT INTO OrgChartPath VALUES ('高橋',  '/高橋/');
INSERT INTO OrgChartPath VALUES ('鈴木',  '/高橋/鈴木/');
INSERT INTO OrgChartPath VALUES ('藤井',  '/高橋/藤井/');
INSERT INTO OrgChartPath VALUES ('吉村',  '/高橋/藤井/吉村/');
INSERT INTO OrgChartPath VALUES ('木曽',  '/高橋/藤井/吉村/木曽/' );
INSERT INTO OrgChartPath VALUES ('香川',  '/高橋/藤井/香川/' );
INSERT INTO OrgChartPath VALUES ('高田',  '/高橋/藤井/高田/' );

-- 自分の回答
WITH RECURSIVE R AS (
    SELECT emp, path, split_part(path, '/', 2) AS cur, 2 AS lvl FROM OrgChartPath
  UNION ALL
    SELECT emp, path, split_part(path, '/', lvl + 1), lvl + 1
    FROM R
    WHERE split_part(path, '/', lvl + 1) <> ''
)
SELECT 
  emp,
  MAX(CASE WHEN rn = 2 THEN cur END) AS lvl0,
  MAX(CASE WHEN rn = 3 THEN cur END) AS lvl1,
  MAX(CASE WHEN rn = 4 THEN cur END) AS lvl2
FROM (
  SELECT emp, cur, ROW_NUMBER() OVER (PARTITION BY emp ORDER BY lvl DESC) AS rn
  FROM R
) T
GROUP BY emp
ORDER BY MAX(rn);

-- 模範解答
SELECT 
  O1.emp,
  (SELECT emp FROM OrgChartPath WHERE path = MAX(O2.path)) AS lvl0,
  (SELECT emp FROM OrgChartPath WHERE path = MAX(O3.path)) AS lvl1,
  (SELECT emp FROM OrgChartPath WHERE path = MAX(O4.path)) AS lvl2
FROM OrgChartPath O1
LEFT OUTER JOIN OrgChartPath O2 ON O1.path LIKE (O2.path || '_%')
LEFT OUTER JOIN OrgChartPath O3 ON O2.path LIKE (O3.path || '_%')
LEFT OUTER JOIN OrgChartPath O4 ON O3.path LIKE (O4.path || '_%')
GROUP BY O1.emp;
 