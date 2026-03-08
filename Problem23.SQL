DROP TABLE IF EXISTS DateRanges;
CREATE TABLE DateRanges
(start_date DATE NOT NULL,
 end_date DATE NOT NULL,
          CHECK(start_date <= end_date),
   CONSTRAINT pk_DateRanges PRIMARY KEY (start_date));

INSERT INTO DateRanges VALUES ('2025-01-01', '2025-01-03');
INSERT INTO DateRanges VALUES ('2025-01-02', '2025-01-04');
INSERT INTO DateRanges VALUES ('2025-01-04', '2025-01-05');
INSERT INTO DateRanges VALUES ('2025-01-06', '2025-01-09');

SELECT D1.start_date, D2.start_date
FROM DateRanges D1
JOIN DateRanges D2 ON D1.start_date <= D2.start_date
ORDER BY D1.start_date, D2.start_date