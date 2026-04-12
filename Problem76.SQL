DROP TABLE IF EXISTS Heights;

CREATE TABLE Heights
(name    VARCHAR(16) PRIMARY KEY,
 height  INTEGER NOT NULL);

INSERT INTO Heights VALUES ('田中',   167);
INSERT INTO Heights VALUES ('藤原',   153);
INSERT INTO Heights VALUES ('葛西',   182);
INSERT INTO Heights VALUES ('米原',   159);
INSERT INTO Heights VALUES ('紀藤',   190);
INSERT INTO Heights VALUES ('佐々木', 172);
INSERT INTO Heights VALUES ('轟',     178);
INSERT INTO Heights VALUES ('向井',   185);

SELECT 
  CASE WHEN height < 160 THEN '150cm台'
       WHEN height < 170 THEN '160cm台'
       WHEN height < 180 THEN '170cm台'
       ELSE                   'それ以上' END AS cls,
  COUNT(*)
FROM Heights
GROUP BY cls