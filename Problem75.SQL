DROP TABLE IF EXISTS PopTbl;
CREATE TABLE PopTbl
(pref_name VARCHAR(32) PRIMARY KEY,
 population INTEGER NOT NULL);

INSERT INTO PopTbl VALUES('徳島', 100);
INSERT INTO PopTbl VALUES('香川', 200);
INSERT INTO PopTbl VALUES('愛媛', 150);
INSERT INTO PopTbl VALUES('高知', 200);
INSERT INTO PopTbl VALUES('福岡', 300);
INSERT INTO PopTbl VALUES('佐賀', 100);
INSERT INTO PopTbl VALUES('長崎', 200);
INSERT INTO PopTbl VALUES('東京', 400);
INSERT INTO PopTbl VALUES('群馬', 50);

-- 自分の回答
SELECT
  area,
  SUM(population)
FROM (
  SELECT
    pref_name,
    population,
    CASE
      WHEN pref_name IN ('徳島', '香川', '愛媛', '高知') THEN '四国'
      WHEN pref_name IN ('福岡', '佐賀', '長崎', '熊本', '大分', '宮崎', '鹿児島') THEN '九州'
      ELSE 'その他'
    END AS area
  FROM PopTbl
) 
GROUP BY area;

-- 模範解答

SELECT
  CASE
    WHEN pref_name IN ('徳島', '香川', '愛媛', '高知') THEN '四国'
    WHEN pref_name IN ('福岡', '佐賀', '長崎', '熊本', '大分', '宮崎', '鹿児島') THEN '九州'
    ELSE 'その他'
  END AS area,
  SUM(population)
FROM PopTbl
GROUP BY area;