DROP TABLE IF EXISTS Routes;
CREATE TABLE Routes
(source_city VARCHAR(32),
 destination_city VARCHAR(32) , 
 distance INTEGER NOT NULL,
 CONSTRAINT pk_Cities PRIMARY KEY (source_city, destination_city));

INSERT INTO Routes (source_city, destination_city, distance) VALUES ('Chicago', 'Boston', 985);
INSERT INTO Routes (source_city, destination_city, distance) VALUES ('Boston', 'Chicago', 985);
INSERT INTO Routes (source_city, destination_city, distance) VALUES ('Boston', 'New York', 215);
INSERT INTO Routes (source_city, destination_city, distance) VALUES ('New York', 'Boston', 215);
INSERT INTO Routes (source_city, destination_city, distance) VALUES ('New York', 'Philadelphia', 95);
INSERT INTO Routes (source_city, destination_city, distance) VALUES ('Philadelphia', 'New York', 95);
INSERT INTO Routes (source_city, destination_city, distance) VALUES ('Philadelphia', 'Washington', 140);
INSERT INTO Routes (source_city, destination_city, distance) VALUES ('Washington', 'Philadelphia', 140);
INSERT INTO Routes (source_city, destination_city, distance) VALUES ('Washington', 'Atlanta', 640);
INSERT INTO Routes (source_city, destination_city, distance) VALUES ('Atlanta', 'Washington', 640);
INSERT INTO Routes (source_city, destination_city, distance) VALUES ('Atlanta', 'Miami', 660);
INSERT INTO Routes (source_city, destination_city, distance) VALUES ('Miami', 'Atlanta', 660);

INSERT INTO Routes (source_city, destination_city, distance) VALUES ('New York', 'Chicago', 800);
INSERT INTO Routes (source_city, destination_city, distance) VALUES ('Chicago', 'New York', 800);
INSERT INTO Routes (source_city, destination_city, distance) VALUES ('Philadelphia', 'Miami', 550);
INSERT INTO Routes (source_city, destination_city, distance) VALUES ('Miami', 'Philadelphia', 550);

WITH RECURSIVE CTE AS (
    SELECT 'New York'::VARCHAR AS cur, 0 AS distance, ARRAY['New York'] AS path
  UNION ALL
    SELECT R.destination_city, CTE.distance + R.distance, CTE.path || R.destination_city
    FROM CTE
    JOIN Routes R ON CTE.cur = R.source_city AND R.destination_city <> ALL(CTE.path)
)
SELECT cur, MIN(distance) AS distance
FROM CTE 
GROUP BY cur
ORDER BY distance;