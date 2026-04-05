DROP TABLE IF EXISTS OrgChartNestedSets;
CREATE TABLE OrgChartNestedSets
 (emp VARCHAR(32) PRIMARY KEY,
  lft INTEGER NOT NULL,
  rgt INTEGER NOT NULL,
    CHECK (lft < rgt)); 

INSERT INTO OrgChartNestedSets VALUES ('高橋',  1, 14);
INSERT INTO OrgChartNestedSets VALUES ('鈴木',  2,  3);
INSERT INTO OrgChartNestedSets VALUES ('藤井',  4, 13);
INSERT INTO OrgChartNestedSets VALUES ('吉村',  5,  8);
INSERT INTO OrgChartNestedSets VALUES ('木曽',  6,  7);
INSERT INTO OrgChartNestedSets VALUES ('香川',  9,  10);
INSERT INTO OrgChartNestedSets VALUES ('高田', 11,  12);

SELECT O1.emp, COUNT(*) lvl
FROM OrgChartNestedSets O1
JOIN OrgChartNestedSets O2 ON O1.lft BETWEEN O2.lft AND O2.rgt
GROUP BY O1.emp
ORDER BY lvl