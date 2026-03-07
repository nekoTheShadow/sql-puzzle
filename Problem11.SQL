DROP TABLE IF EXISTS Alphabet;
CREATE TABLE Alphabet
 (letter CHAR(1) PRIMARY KEY); 

INSERT INTO Alphabet VALUES ('a');
INSERT INTO Alphabet VALUES ('b');
INSERT INTO Alphabet VALUES ('c');
INSERT INTO Alphabet VALUES ('d');
INSERT INTO Alphabet VALUES ('e');
INSERT INTO Alphabet VALUES ('f');
INSERT INTO Alphabet VALUES ('g');
INSERT INTO Alphabet VALUES ('h');

SELECT 
  ROW_NUMBER() OVER (ORDER BY letter) AS seq,
  letter
FROM Alphabet