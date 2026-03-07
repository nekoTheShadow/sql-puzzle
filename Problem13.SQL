DROP TABLE IF EXISTS ServicesSchedule;
CREATE TABLE ServicesSchedule
(order_nbr CHAR(10) NOT NULL,
 sch_seq INTEGER NOT NULL CHECK (sch_seq IN (1,2,3)),
 sch_date DATE,
   CONSTRAINT pk_ServicesSchedule PRIMARY KEY (order_nbr, sch_seq));

INSERT INTO ServicesSchedule VALUES('4155526710',   1,  '2025-07-16' );
INSERT INTO ServicesSchedule VALUES('4155526710',   2,  '2025-07-30' ); 
INSERT INTO ServicesSchedule VALUES('4155526710',   3,  '2025-10-01' );
INSERT INTO ServicesSchedule VALUES('4155526711',   1,  '2025-07-16' ); 
INSERT INTO ServicesSchedule VALUES('4155526711',   2,  '2025-07-30' ); 
INSERT INTO ServicesSchedule VALUES('4155526711',   3,   NULL ); 

SELECT 
  order_nbr,
  MAX(CASE WHEN sch_seq = 1 THEN sch_date END) AS proccessed,
  MAX(CASE WHEN sch_seq = 2 THEN sch_date END) AS completed,
  MAX(CASE WHEN sch_seq = 3 THEN sch_date END) AS confirmed
FROM ServicesSchedule
GROUP BY order_nbr