DROP TABLE IF EXISTS OrgChartAdj;
CREATE TABLE OrgChartAdj
 (emp  VARCHAR(32) PRIMARY KEY,
  boss VARCHAR(32),
  role VARCHAR(32) NOT NULL,
    CONSTRAINT fk_OrgChartAdj FOREIGN KEY (boss) REFERENCES OrgChartAdj(emp) ); 

INSERT INTO OrgChartAdj VALUES ('高橋', NULL,  '社長');
INSERT INTO OrgChartAdj VALUES ('鈴木', '高橋', '部長');
INSERT INTO OrgChartAdj VALUES ('藤井', '高橋', '部長');
INSERT INTO OrgChartAdj VALUES ('吉村', '藤井', '課長');
INSERT INTO OrgChartAdj VALUES ('香川', '藤井', '課長');
INSERT INTO OrgChartAdj VALUES ('高田', '藤井', '課長');
INSERT INTO OrgChartAdj VALUES ('木曽', '吉村', 'ヒラ');

WITH RECURSIVE R AS (
  SELECT *, 1 AS lvl FROM OrgChartAdj WHERE emp = '香川'
  UNION 
  SELECT O.*, R.lvl + 1
  FROM OrgChartAdj O
  JOIN R ON O.emp = R.boss
)
SELECT * FROM R;