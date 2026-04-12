DROP TABLE IF EXISTS Boxes;
CREATE TABLE Boxes
(box_id    CHAR(1) NOT NULL,
 dimension CHAR(1) NOT NULL,
 low INTEGER NOT NULL,
 high INTEGER NOT NULL
   CHECK (low < high),
   CONSTRAINT pk_Boxes PRIMARY KEY (box_id, dimension));

INSERT INTO Boxes VALUES ('A', 'x', 0, 2);
INSERT INTO Boxes VALUES ('A', 'y', 0, 2);
INSERT INTO Boxes VALUES ('B', 'x', 1, 3);
INSERT INTO Boxes VALUES ('B', 'y', 1, 4);
INSERT INTO Boxes VALUES ('C', 'x', 10, 12);
INSERT INTO Boxes VALUES ('C', 'y', 0, 4);
INSERT INTO Boxes VALUES ('D', 'x', 5, 9);
INSERT INTO Boxes VALUES ('D', 'y', 3, 5);
INSERT INTO Boxes VALUES ('E', 'x', 6, 7);
INSERT INTO Boxes VALUES ('E', 'y', 3, 4);
INSERT INTO Boxes VALUES ('F', 'x', 5, 8);
INSERT INTO Boxes VALUES ('F', 'y', 6, 7);

SELECT B1.box_id, B2.box_id
FROM Boxes B1
JOIN Boxes B2 ON B1.box_id < B2.box_id AND B1.dimension = B2.dimension
WHERE B1.high BETWEEN B2.low and B2.high
OR B2.high BETWEEN B1.low and B1.high
GROUP BY B1.box_id, B2.box_id
HAVING COUNT(*) = 2
