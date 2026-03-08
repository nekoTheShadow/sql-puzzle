DROP TABLE IF EXISTS Reservations;
CREATE TABLE Reservations
(rsv_id CHAR(4),
 start_date DATE NOT NULL,
 end_date DATE NOT NULL,
          CHECK(start_date <= end_date),
   CONSTRAINT pk_Reservations PRIMARY KEY (rsv_id));


INSERT INTO Reservations VALUES ('R1', '2026-01-01', '2026-01-03');
INSERT INTO Reservations VALUES ('R3', '2026-01-04', '2026-01-05');
INSERT INTO Reservations VALUES ('R4', '2026-01-06', '2026-01-09');
INSERT INTO Reservations VALUES ('R7', '2026-01-12', '2026-01-12');

SELECT *
FROM Reservations
WHERE ('2026-01-07', '2026-01-08')  OVERLAPS (start_date, end_date);

SELECT *
FROM '2026-01-07' BETWEEN start_date AND end_date
  OR '2026-01-08' BETWEEN start_date AND end_date
  OR ('2026-01-07' <= start_date AND '2026-01-08' >= end_date);