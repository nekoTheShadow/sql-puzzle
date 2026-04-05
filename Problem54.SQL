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
    SELECT emp, boss, role, 1 AS lvl
    FROM OrgChartAdj WHERE boss IS NULL
  UNION ALL
    SELECT O.emp, O.boss, O.role, R.lvl + 1
    FROM OrgChartAdj O
    JOIN R ON o.boss = R.emp
)
SELECT * FROM R