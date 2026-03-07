DROP TABLE IF EXISTS CustomerCount;
CREATE TABLE CustomerCount
(record_date DATE,
 dow CHAR(3),
 customers INTEGER,
   CONSTRAINT pk_CustomerCount PRIMARY KEY (record_date));

INSERT INTO CustomerCount (record_date, dow, customers) VALUES ('2024-11-12', 'Mon', 212);
INSERT INTO CustomerCount (record_date, dow, customers) VALUES ('2024-11-13', 'Tue', 540);
INSERT INTO CustomerCount (record_date, dow, customers) VALUES ('2024-11-14', 'Wed', 145);
INSERT INTO CustomerCount (record_date, dow, customers) VALUES ('2024-11-15', 'Thr', 321);
INSERT INTO CustomerCount (record_date, dow, customers) VALUES ('2024-11-16', 'Fri', 670);
INSERT INTO CustomerCount (record_date, dow, customers) VALUES ('2024-11-17', 'Sat', 518);
INSERT INTO CustomerCount (record_date, dow, customers) VALUES ('2024-11-18', 'Sun', 420);
INSERT INTO CustomerCount (record_date, dow, customers) VALUES ('2024-11-19', 'Mon', 376);
INSERT INTO CustomerCount (record_date, dow, customers) VALUES ('2024-11-20', 'Tue', 222);
INSERT INTO CustomerCount (record_date, dow, customers) VALUES ('2024-11-21', 'Wed', 518);
INSERT INTO CustomerCount (record_date, dow, customers) VALUES ('2024-11-22', 'Thr', 842);
INSERT INTO CustomerCount (record_date, dow, customers) VALUES ('2024-11-23', 'Fri', 632);
INSERT INTO CustomerCount (record_date, dow, customers) VALUES ('2024-11-24', 'Sat', 190);
INSERT INTO CustomerCount (record_date, dow, customers) VALUES ('2024-11-25', 'Sun', 341);

SELECT
  SUM(CASE WHEN dow = 'Mon' THEN customers ELSE 0 END) AS Mon,
  SUM(CASE WHEN dow = 'Tue' THEN customers ELSE 0 END) AS Tue,
  SUM(CASE WHEN dow = 'Wed' THEN customers ELSE 0 END) AS Wed,
  SUM(CASE WHEN dow = 'Thu' THEN customers ELSE 0 END) AS Thu,
  SUM(CASE WHEN dow = 'Fri' THEN customers ELSE 0 END) AS Fri,
  SUM(CASE WHEN dow = 'Sat' THEN customers ELSE 0 END) AS Sat,
  SUM(CASE WHEN dow = 'Sun' THEN customers ELSE 0 END) AS Sun
FROM CustomerCount;