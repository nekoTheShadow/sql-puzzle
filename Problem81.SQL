DROP TABLE IF EXISTS MonthlySales;
CREATE TABLE MonthlySales (
  month_id INTEGER PRIMARY KEY,
  month_name VARCHAR(10),
  cumulative_sales INTEGER );

INSERT INTO MonthlySales VALUES (1, 'Jan', 5000);
INSERT INTO MonthlySales VALUES (2, 'Feb', 9500);
INSERT INTO MonthlySales VALUES (3, 'Mar', 15200);
INSERT INTO MonthlySales VALUES (4, 'Apr', 21900);
INSERT INTO MonthlySales VALUES (5, 'May', 29800);
INSERT INTO MonthlySales VALUES (6, 'Jun', 38700);

SELECT *, cumulative_sales - COALESCE(LAG(cumulative_sales) OVER (ORDER BY month_id), 0)
FROM MonthlySales