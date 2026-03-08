DROP TABLE IF EXISTS PostalHistory;
CREATE TABLE PostalHistory
(name CHAR(1),
 pcode CHAR(7),
 new_pcode CHAR(7),
   CONSTRAINT pk_name_pcode PRIMARY KEY(name, pcode));

CREATE INDEX idx_new_pcode ON PostalHistory(new_pcode);

INSERT INTO PostalHistory VALUES ('A', '4130001', '4130002');
INSERT INTO PostalHistory VALUES ('A', '4130002', '4130103');
INSERT INTO PostalHistory VALUES ('A', '4130103', NULL );
INSERT INTO PostalHistory VALUES ('B', '4130041', NULL );
INSERT INTO PostalHistory VALUES ('C', '4103213', '4380824');
INSERT INTO PostalHistory VALUES ('C', '4380824', NULL );

WITH RECURSIVE T AS (
    SELECT 0 AS lvl, name, pcode, new_pcode 
    FROM PostalHistory 
    WHERE new_pcode IS NULL
  UNION ALL
    SELECT T.lvl + 1, P.name, P.pcode, P.new_pcode
    FROM T
    JOIN PostalHistory P ON T.name = P.name AND T.pcode = P.new_pcode
)
SELECT name, pcode, new_pcode
FROM (
  SELECT name, pcode, new_pcode, ROW_NUMBER() OVER (PARTITION BY name ORDER BY lvl DESC) AS rn
  FROM T
)
WHERE rn = 1