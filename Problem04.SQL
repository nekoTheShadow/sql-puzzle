DROP TABLE IF EXISTS SomeTbl;
CREATE TABLE SomeTbl (some_alpha CHAR(6) CHECK (some_alpha ~ '[A-Za-z]'));

-- OK
INSERT INTO SomeTbl (some_alpha) VALUES ('12345a');
INSERT INTO SomeTbl (some_alpha) VALUES ('1234ab');
INSERT INTO SomeTbl (some_alpha) VALUES ('abcdef');

-- NG
-- INSERT INTO SomeTbl (some_alpha) VALUES ('123456');
-- INSERT INTO SomeTbl (some_alpha) VALUES ('あいうえお');
-- INSERT INTO SomeTbl (some_alpha) VALUES ('!"#$%&');