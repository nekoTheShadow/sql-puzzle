DROP TABLE IF EXISTS Prefectures;
CREATE TABLE Prefectures
(pref_name VARCHAR(48) NOT NULL,
   CONSTRAINT pk_Pref PRIMARY KEY (pref_name));

INSERT INTO Prefectures VALUES ('01:北海道');
INSERT INTO Prefectures VALUES ('02:青森県');
INSERT INTO Prefectures VALUES ('03:秋田県');
INSERT INTO Prefectures VALUES ('30:和歌山県');
INSERT INTO Prefectures VALUES ('46:鹿児島県');

SELECT regexp_substr(pref_name, ':(.*)', 1, 1, 'i', 1)
FROM Prefectures