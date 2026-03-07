DROP TABLE IF EXISTS Class_A;
DROP TABLE IF EXISTS Class_B;

CREATE TABLE Class_A
(name     VARCHAR(32),
 birthday DATE,
   CONSTRAINT pk_Class_A PRIMARY KEY (name) );

CREATE TABLE Class_B
(name     VARCHAR(32),
 birthday DATE ,
   CONSTRAINT pk_Class_B PRIMARY KEY (name) );

INSERT INTO Class_A (name, birthday) VALUES ('在原努',   '2011/11/13');
INSERT INTO Class_A (name, birthday) VALUES ('芦田京子', '2012/10/24');
INSERT INTO Class_A (name, birthday) VALUES ('辺見洋三', '2010/04/11');
INSERT INTO Class_A (name, birthday) VALUES ('古賀誠',   '2012/06/22');
INSERT INTO Class_A (name, birthday) VALUES ('三浦晴美', '2011/09/30');

INSERT INTO Class_B (name, birthday) VALUES ('ケリー・ウィーバー',   '2011/11/13');
INSERT INTO Class_B (name, birthday) VALUES ('マーク・グリーン',     '2010/07/05');
INSERT INTO Class_B (name, birthday) VALUES ('ジョン・カーター',     '2012/06/18');
INSERT INTO Class_B (name, birthday) VALUES ('ロバート・ロマノ',     NULL);
INSERT INTO Class_B (name, birthday) VALUES ('エリザベス・コーデイ', '2011/09/30');

SELECT *
FROM Class_A
WHERE NOT EXISTS (
  SELECT *
  FROM Class_B
  WHERE Class_A.birthday = Class_B.birthday
)