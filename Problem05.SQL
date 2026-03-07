DROP TABLE IF EXISTS NoTbl;
CREATE TABLE NoTbl (no_alpha CHAR(6) CHECK (no_alpha !~ '[A-Za-z]'));

-- NG
-- INSERT INTO NoTbl (no_alpha) VALUES ('12345a');
-- INSERT INTO NoTbl (no_alpha) VALUES ('1234ab');
-- INSERT INTO NoTbl (no_alpha) VALUES ('abcdef');

-- OK
INSERT INTO NoTbl (no_alpha) VALUES ('123456');
INSERT INTO NoTbl (no_alpha) VALUES ('あいうえお');
INSERT INTO NoTbl (no_alpha) VALUES ('!"#$%&');