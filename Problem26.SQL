DROP TABLE IF EXISTS Icecreams;
CREATE TABLE Icecreams
(sale_date DATE NOT NULL,
 flavor    CHAR(32) NOT NULL,
 sale_amt  INTEGER NOT NULL,
   CONSTRAINT pk_Icecreams PRIMARY KEY(sale_date, flavor));

INSERT INTO Icecreams VALUES ('2026-01-01', 'コットンキャンディ', 12000);
INSERT INTO Icecreams VALUES ('2026-01-01', 'ティーオーレ', 8000);
INSERT INTO Icecreams VALUES ('2026-01-01', '抹茶', 32000);
INSERT INTO Icecreams VALUES ('2026-01-01', 'ラムレーズン', 45000);
INSERT INTO Icecreams VALUES ('2026-01-01', 'チョコミント', 17000);
INSERT INTO Icecreams VALUES ('2026-01-02', 'ティーオーレ', 20000);
INSERT INTO Icecreams VALUES ('2026-01-02', 'マスクメロン', 3000);
INSERT INTO Icecreams VALUES ('2026-01-02', '抹茶', 8000);
INSERT INTO Icecreams VALUES ('2026-01-02', 'チョコミント', 29000);
INSERT INTO Icecreams VALUES ('2026-01-02', 'オレンジソルベ', 45000);
INSERT INTO Icecreams VALUES ('2026-01-03', '抹茶', 21000);
INSERT INTO Icecreams VALUES ('2026-01-03', 'コットンキャンディ', 9000);
INSERT INTO Icecreams VALUES ('2026-01-03', 'ラムレーズン', 8900);
INSERT INTO Icecreams VALUES ('2026-01-04', 'チョコミント', 7600);
INSERT INTO Icecreams VALUES ('2026-01-04', 'オレンジソルベ', 7600);
INSERT INTO Icecreams VALUES ('2026-01-04', 'ラムレーズン', 50000);

SELECT I1.sale_date, I2.flavor FROM Icecreams I1 CROSS JOIN  Icecreams I2
EXCEPT 
SELECT sale_date, flavor FROM Icecreams