DROP TABLE IF EXISTS Products;
CREATE TABLE Products
(product_id INTEGER NOT NULL,
 name VARCHAR(16) NOT NULL,
 price INTEGER NOT NULL,
   CONSTRAINT pk_Products PRIMARY KEY(product_id));
INSERT INTO Products VALUES(1, 'りんご',    50);
INSERT INTO Products VALUES(2, 'みかん',    100);
INSERT INTO Products VALUES(3, 'みかん',    100);
INSERT INTO Products VALUES(4, 'みかん',    100);
INSERT INTO Products VALUES(5, 'バナナ',    80);

-- 自分の回答
-- DELETE
-- FROM Products P1
-- WHERE EXISTS (
--   SELECT *
--   FROM Products P2
--   WHERE P1.product_id > P2.product_id
--   AND P1.name = P2.name
--   AND P1.price = P2.price
-- );

-- 模範解答
DELETE FROM Products
WHERE product_id NOT IN (
  SELECT MAX(product_id) FROM Products GROUP BY name, price
);

SELECT * FROM Products;