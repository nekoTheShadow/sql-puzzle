DROP TABLE IF EXISTS Variables;
CREATE TABLE Variables
(key_col CHAR(1),
 x   INTEGER,
 y   INTEGER,
 z   INTEGER,
   CONSTRAINT pk_Variables PRIMARY KEY (key_col));


INSERT INTO Variables VALUES ('A', 1, 2, 3);
INSERT INTO Variables VALUES ('B', 30, 20, 10);
INSERT INTO Variables VALUES ('C', NULL, 15, 30);
INSERT INTO Variables VALUES ('D', 10, NULL, 45);
INSERT INTO Variables VALUES ('E', NULL, NULL, 50);
INSERT INTO Variables VALUES ('F', NULL, NULL, NULL);
INSERT INTO Variables VALUES ('G', NULL, 100, NULL);

SELECT key_col, GREATEST(x, y)
FROM Variables