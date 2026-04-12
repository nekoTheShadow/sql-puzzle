DROP TABLE IF EXISTS Lines;
CREATE TABLE Lines
(line_id   CHAR(1) NOT NULL,
 dimension CHAR(1) NOT NULL,
 low  INTEGER NOT NULL,
 high INTEGER NOT NULL,
   CONSTRAINT pk_lines PRIMARY KEY (line_id, dimension),
   CHECK (low < high));

INSERT INTO Lines VALUES ('A', 'x', 0, 2);
INSERT INTO Lines VALUES ('B', 'x', 1, 3);
INSERT INTO Lines VALUES ('C', 'x', 10, 12);
INSERT INTO Lines VALUES ('D', 'x', 5, 9);
INSERT INTO Lines VALUES ('E', 'x', 6, 7);

SELECT L1.line_id, L2.line_id
FROM Lines L1
JOIN Lines L2 ON L1.line_id < L2.line_id
WHERE L1.high BETWEEN L2.low AND L2.high
OR    L2.high BETWEEN L1.low AND L1.high