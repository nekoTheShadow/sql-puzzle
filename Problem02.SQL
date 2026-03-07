DROP TABLE IF EXISTS Personnel;
DROP TABLE IF EXISTS Department;

CREATE TABLE Personnel (emp CHAR(32), age INTEGER, department CHAR(32), CONSTRAINT pk_Personnel PRIMARY KEY (emp));
CREATE TABLE Department (department CHAR(32), CONSTRAINT pk_Department PRIMARY KEY (department));

INSERT INTO Personnel (emp, age, department) VALUES
('山田信二', 28, '営業'),
('高見恵三', 43, '研究開発'),
('吉田洋子', 33, '総務'),
('古沢香織', 42, '営業'),
('武田宏', 30, '人事');

INSERT INTO Department (department) VALUES
('営業'),
('研究開発'),
('総務'),
('人事');

ALTER TABLE Personnel
ADD CONSTRAINT fk_personnel_department
FOREIGN KEY (department)
REFERENCES Department(department);

-- NG
-- INSERT INTO Personnel (emp, age, department) VALUES ('後藤啓二', 40, '広報');
-- DELETE FROM Department WHERE TRIM(department) = '営業';