DROP TABLE IF EXISTS OrgChartAdjacency;
CREATE TABLE OrgChartAdjacency (
  emp  VARCHAR(32),
  boss VARCHAR(32),
  CONSTRAINT pk_OrgChartAdjacency PRIMARY KEY (emp)
);

INSERT INTO OrgChartAdjacency VALUES ('アダム', NULL);
INSERT INTO OrgChartAdjacency VALUES ('イブ', 'アダム');
INSERT INTO OrgChartAdjacency VALUES ('セト', 'アダム');
INSERT INTO OrgChartAdjacency VALUES ('カイン','セト');
INSERT INTO OrgChartAdjacency VALUES ('アベル','セト');
INSERT INTO OrgChartAdjacency VALUES ('ノア', 'セト');
INSERT INTO OrgChartAdjacency VALUES ('ヨブ', 'カイン');

ALTER TABLE OrgChartAdjacency
ADD CONSTRAINT fk_OrgChartAdjacency 
FOREIGN KEY (boss) REFERENCES OrgChartAdjacency (emp):