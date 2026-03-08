DROP TABLE IF EXISTS Class_A;
DROP TABLE IF EXISTS Class_B;

CREATE TABLE Class_A
(id   CHAR(1), 
 name VARCHAR(16), 
   CONSTRAINT pk_Class_A PRIMARY KEY(id));

CREATE TABLE Class_B
(id   CHAR(1), 
 name VARCHAR(16), 
   CONSTRAINT pk_Class_B PRIMARY KEY(id));

INSERT INTO Class_A (id, name) VALUES('1', '田中');
INSERT INTO Class_A (id, name) VALUES('2', '鈴木');
INSERT INTO Class_A (id, name) VALUES('3', '伊集院');

INSERT INTO Class_B (id, name) VALUES('1', '田中');
INSERT INTO Class_B (id, name) VALUES('2', '鈴木');
INSERT INTO Class_B (id, name) VALUES('4', '西園寺');

SELECT COALESCE(A.id, B.id), COALESCE(A.name, B.name)
FROM Class_A A FULL OUTER JOIN Class_B B ON A.id = B.id
WHERE A.id IS NULL OR B.id IS NULL