DROP TABLE IF EXISTS Weights;
CREATE TABLE Weights
(student_id    CHAR(4) PRIMARY KEY,
 weight     INTEGER);


-- INSERT INTO Weights VALUES('A100',    50);
-- INSERT INTO Weights VALUES('A101',    55);
-- INSERT INTO Weights VALUES('A124',    55);
-- INSERT INTO Weights VALUES('B343',    60);
-- INSERT INTO Weights VALUES('B346',    72);
-- INSERT INTO Weights VALUES('C563',    72);
-- INSERT INTO Weights VALUES('C345',    72);

INSERT INTO Weights VALUES('A100',    50);
INSERT INTO Weights VALUES('A101',    55);
INSERT INTO Weights VALUES('A124',    55);
INSERT INTO Weights VALUES('B343',    60);
INSERT INTO Weights VALUES('B346',    72);
INSERT INTO Weights VALUES('C563',    72);

SELECT AVG(weight)
FROM (
  SELECT 
    weight,
    ROW_NUMBER() OVER (ORDER BY weight ASC , student_id ASC ) AS hi,
    ROW_NUMBER() OVER (ORDER BY weight DESC, student_id DESC) AS lo
  FROM Weights
) T
WHERE hi IN (lo, lo + 1, lo -1);

SELECT PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY weight) 
FROM Weights;
