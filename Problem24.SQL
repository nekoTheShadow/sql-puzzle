DROP TABLE IF EXISTS Timesheets;
CREATE TABLE Timesheets
(job_id CHAR(4),
 start_date DATE NOT NULL,
 end_date DATE NOT NULL,
          CHECK(start_date <= end_date),
   CONSTRAINT pk_Timesheets PRIMARY KEY (job_id));

INSERT INTO Timesheets VALUES ('J1', '2025-01-01', '2025-01-03');
INSERT INTO Timesheets VALUES ('J2', '2025-01-02', '2025-01-04');
INSERT INTO Timesheets VALUES ('J3', '2025-01-04', '2025-01-05');
INSERT INTO Timesheets VALUES ('J4', '2025-01-06', '2025-01-09');
INSERT INTO Timesheets VALUES ('J5', '2025-01-09', '2025-01-09');
INSERT INTO Timesheets VALUES ('J6', '2025-01-09', '2025-01-09');
INSERT INTO Timesheets VALUES ('J7', '2025-01-12', '2025-01-15');
INSERT INTO Timesheets VALUES ('J8', '2025-01-13', '2025-01-14');
INSERT INTO Timesheets VALUES ('J9', '2025-01-14', '2025-01-14');
INSERT INTO Timesheets VALUES ('J10', '2025-01-17', '2025-01-17');

-- 回答
WITH RECURSIVE
T AS ( 
  SELECT job_id, start_date, end_date, ROW_NUMBER() OVER (ORDER BY start_date ASC, end_date DESC) AS rn
  FROM Timesheets
),
R AS (
    SELECT 
      job_id, 
      start_date, 
      end_date, 
      rn, 
      rn AS parent_rn
    FROM T 
    WHERE rn = 1
  UNION ALL
    SELECT 
      T.job_id, 
      T.start_date,
      CASE WHEN T.start_date <= R.end_date THEN GREATEST(R.end_date, T.end_date) ELSE T.end_date END,
      T.rn,
      CASE WHEN T.start_date <= R.end_date THEN R.parent_rn ELSE T.rn END 
    FROM R 
    JOIN T T ON R.rn + 1 = T.rn
)
SELECT MIN(start_date), MAX(end_date) FROM R GROUP BY parent_rn;

-- 模範解答
SELECT start_date, MIN(end_date)
FROM (
  SELECT T1.start_date, T2.end_date
  FROM Timesheets T1, Timesheets T2, Timesheets T3
  WHERE T1.start_date <= T2.start_date
  GROUP BY T1.start_date, T2.end_date
  HAVING COUNT(
    CASE WHEN (T1.start_date > T3.start_date AND T1.start_date <= T3.end_date) OR (T2.end_date >= T3.start_date AND T2.end_date < T3.end_date) THEN
      1
    END
  ) = 0
) T (start_date, end_date)
GROUP BY start_date