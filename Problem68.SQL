DROP TABLE IF EXISTS Closure;
DROP TABLE IF EXISTS OrgChart;


CREATE TABLE OrgChart
 (emp  VARCHAR(32) PRIMARY KEY,
  role VARCHAR(32) NOT NULL,
  tree_id INTEGER  UNIQUE NOT NULL); 

CREATE TABLE Closure
(parent INTEGER NOT NULL,
 child  INTEGER NOT NULL,
   CONSTRAINT pk_Closure PRIMARY KEY (parent, child),
   CONSTRAINT fk_parent FOREIGN KEY  (parent) REFERENCES OrgChart (tree_id),
   CONSTRAINT fk_child  FOREIGN KEY  (child)  REFERENCES OrgChart (tree_id));


INSERT INTO OrgChart VALUES ('高橋',  '社長', 1);
INSERT INTO OrgChart VALUES ('鈴木',  '部長', 2);
INSERT INTO OrgChart VALUES ('藤井',  '部長', 3);
INSERT INTO OrgChart VALUES ('吉村',  '課長', 4);
INSERT INTO OrgChart VALUES ('香川',  '課長', 5);
INSERT INTO OrgChart VALUES ('高田',  '課長', 6);
INSERT INTO OrgChart VALUES ('木曽',  'ヒラ', 7);

INSERT INTO Closure VALUES (1, 1);
INSERT INTO Closure VALUES (1, 2);
INSERT INTO Closure VALUES (1, 3);
INSERT INTO Closure VALUES (1, 4);
INSERT INTO Closure VALUES (1, 5);
INSERT INTO Closure VALUES (1, 6);
INSERT INTO Closure VALUES (1, 7);
INSERT INTO Closure VALUES (2, 2);
INSERT INTO Closure VALUES (3, 3);
INSERT INTO Closure VALUES (3, 4);
INSERT INTO Closure VALUES (3, 5);
INSERT INTO Closure VALUES (3, 6);
INSERT INTO Closure VALUES (3, 7);
INSERT INTO Closure VALUES (4, 4);
INSERT INTO Closure VALUES (4, 7);
INSERT INTO Closure VALUES (5, 5);
INSERT INTO Closure VALUES (6, 6);
INSERT INTO Closure VALUES (7, 7);

SELECT emp, rn
FROM OrgChart O
JOIN (
  SELECT parent, ROW_NUMBER() OVER (ORDER BY COUNT(*) DESC) rn
  FROM Closure
  GROUP BY parent
) C ON O.tree_id = C.parent
WHERE rn = 1;