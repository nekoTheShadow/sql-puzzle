DROP TABLE IF EXISTS Fruits;
CREATE TABLE Fruits (name CHAR(16));
INSERT INTO Fruits (name) VALUES ('Orange'), ('Orange'), ('Apple'), ('Apple'), ('Apple'), ('Grape');

---

ALTER TABLE Fruits ADD COLUMN id UUID;
UPDATE Fruits SET id = gen_random_uuid();
ALTER TABLE Fruits ALTER COLUMN id SET NOT NULL;
ALTER TABLE Fruits ADD PRIMARY KEY (id);

SELECT *
FROM Fruits;  