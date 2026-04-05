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
SELECT *
FROM OrgChartPath O1
WHERE NOT EXISTS (
  SELECT *
  FROM OrgChartPath O2
  WHERE (O1.path LIKE O2.path || '_%')
);

-- 模範解答
SELECT *
FROM OrgChartPath
WHERE emp = REPLACE(path, '/', '')