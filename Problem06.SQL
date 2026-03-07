DROP TABLE IF EXISTS AllTbl;
CREATE TABLE AllTbl (all_alpha CHAR(6) CHECK (all_alpha ~ '^[A-Za-z]*$'));

-- OK
INSERT INTO AllTbl (all_alpha) VALUES ('ABCDEF');
INSERT INTO AllTbl (all_alpha) VALUES ('abcdef');
INSERT INTO AllTbl (all_alpha) VALUES ('AbCdEf');

-- NG
-- INSERT INTO AllTbl (all_alpha) VALUES ('12345a');
-- INSERT INTO AllTbl (all_alpha) VALUES ('1234ab');
-- INSERT INTO AllTbl (all_alpha) VALUES ('abcde0');
-- INSERT INTO AllTbl (all_alpha) VALUES ('abc2de');
-- INSERT INTO AllTbl (all_alpha) VALUES ('');