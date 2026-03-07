DROP TABLE IF EXISTS Smokers;

CREATE TABLE Smokers(
  name CHAR(16) NOT NULL,
  age  INTEGER  NOT NULL,
  smoker CHAR(1) NOT NULL,
  CONSTRAINT pk_Smoker PRIMARY KEY (name)
);

ALTER TABLE Smokers ADD CONSTRAINT check_smoker CHECK (NOT(age < 20 AND smoker = 'Y'));

-- OK
INSERT INTO Smokers VALUES ('ヒルベルト', 20, 'Y');
INSERT INTO Smokers VALUES ('デデキント', 35, 'Y');
INSERT INTO Smokers VALUES ('ペアノ' , 19, 'N');
INSERT INTO Smokers VALUES ('ツェルメロ', 20, 'N');
INSERT INTO Smokers VALUES ('コーシー', 30, 'N');

-- NG
INSERT INTO Smokers VALUES ('カントール', 16, 'Y');