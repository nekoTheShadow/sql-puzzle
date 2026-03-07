DROP TABLE IF EXISTS Badges;
CREATE TABLE Badges (
  badge_nbr    INTEGER NOT NULL,
  emp_id       INTEGER NOT NULL,
  issued_date  DATE    NOT NULL,
  badge_status CHAR(1) NOT NULL
  CHECK (badge_status IN ('A', 'I')),
  CONSTRAINT pk_Badges PRIMARY KEY (badge_nbr)
);

-- 二つの入館証がActive
INSERT INTO Badges(badge_nbr, emp_id, issued_date, badge_status) VALUES (1, 1, '2024-11-14', 'A');
INSERT INTO Badges(badge_nbr, emp_id, issued_date, badge_status) VALUES (2, 1, '2024-10-14', 'I');
INSERT INTO Badges(badge_nbr, emp_id, issued_date, badge_status) VALUES (3, 1, '2024-09-14', 'A');

-- 最新ではない入館証がActive
INSERT INTO Badges(badge_nbr, emp_id, issued_date, badge_status) VALUES (4, 2, '2024-12-07', 'A');
INSERT INTO Badges(badge_nbr, emp_id, issued_date, badge_status) VALUES (5, 2, '2024-12-08', 'I');
INSERT INTO Badges(badge_nbr, emp_id, issued_date, badge_status) VALUES (6, 2, '2024-05-20', 'I');

-- すべての入館証がInactive
INSERT INTO Badges(badge_nbr, emp_id, issued_date, badge_status) VALUES (7, 3, '2024-04-07', 'I');
INSERT INTO Badges(badge_nbr, emp_id, issued_date, badge_status) VALUES (8, 3, '2024-05-19', 'I');
INSERT INTO Badges(badge_nbr, emp_id, issued_date, badge_status) VALUES (9, 3, '2024-06-01', 'I');

-- 不正なデータを探す
SELECT emp_id
FROM Badges
GROUP BY emp_id
HAVING SUM(CASE WHEN badge_status = 'A' THEN 1 ELSE 0 END) > 1;

-- クレンジング
UPDATE Badges
SET badge_status = 
  CASE WHEN issued_date = (SELECT MAX(issued_date) FROM Badges AS B WHERE Badges.emp_id = B.emp_id) THEN
    'A'
  ELSE
    'I'
  END;
  
SELECT * FROM Badges;