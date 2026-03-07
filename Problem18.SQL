DROP TABLE IF EXISTS Receipts;
CREATE TABLE Receipts
(customer_id   CHAR(4) NOT NULL, 
 seq           INTEGER NOT NULL, 
 price         INTEGER NOT NULL, 
   CONSTRAINT pk_Receipts PRIMARY KEY (customer_id, seq));

INSERT INTO Receipts VALUES ('A',   1   ,500    );
INSERT INTO Receipts VALUES ('A',   2   ,1000   );
INSERT INTO Receipts VALUES ('A',   3   ,700    );
INSERT INTO Receipts VALUES ('B',   5   ,100    );
INSERT INTO Receipts VALUES ('B',   6   ,5000   );
INSERT INTO Receipts VALUES ('B',   7   ,300    );
INSERT INTO Receipts VALUES ('B',   9   ,200    );
INSERT INTO Receipts VALUES ('B',   12  ,1000   );
INSERT INTO Receipts VALUES ('C',   10  ,600    );
INSERT INTO Receipts VALUES ('C',   20  ,100    );
INSERT INTO Receipts VALUES ('C',   45  ,200    );
INSERT INTO Receipts VALUES ('C',   70  ,50     );
INSERT INTO Receipts VALUES ('D',   3   ,2000   );

-- 自分の解答
SELECT *
FROM (
  SELECT *, ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY seq) AS rn
  FROM Receipts
) T
WHERE rn = 3;

-- 模範解答
SELECT *
FROM (
  SELECT *, NTH_VALUE(seq, 3) OVER (PARTITION BY customer_id ORDER BY seq) AS min_seq
  FROM Receipts
) T
WHERE seq = min_seq