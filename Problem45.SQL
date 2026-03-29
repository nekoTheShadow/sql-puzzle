DROP TABLE IF EXISTS StockPrice;
CREATE TABLE StockPrice
(deal_date   DATE,
 ticker_symbol CHAR(4),
 stock_price INTEGER,
   CONSTRAINT pk_StockPrice PRIMARY KEY (deal_date, ticker_symbol));

INSERT INTO StockPrice (deal_date, ticker_symbol, stock_price) VALUES ('2025-04-01', 'AAAA', 120);
INSERT INTO StockPrice (deal_date, ticker_symbol, stock_price) VALUES ('2025-04-02', 'AAAA', 125);
INSERT INTO StockPrice (deal_date, ticker_symbol, stock_price) VALUES ('2025-04-03', 'AAAA', 150);
INSERT INTO StockPrice (deal_date, ticker_symbol, stock_price) VALUES ('2025-04-04', 'AAAA', 90);
INSERT INTO StockPrice (deal_date, ticker_symbol, stock_price) VALUES ('2025-04-05', 'AAAA', 104);
INSERT INTO StockPrice (deal_date, ticker_symbol, stock_price) VALUES ('2025-04-06', 'AAAA', 190);
INSERT INTO StockPrice (deal_date, ticker_symbol, stock_price) VALUES ('2025-04-01', 'BBBB', 300);
INSERT INTO StockPrice (deal_date, ticker_symbol, stock_price) VALUES ('2025-04-05', 'BBBB', 200);
INSERT INTO StockPrice (deal_date, ticker_symbol, stock_price) VALUES ('2025-04-07', 'BBBB', 150);
INSERT INTO StockPrice (deal_date, ticker_symbol, stock_price) VALUES ('2025-04-09', 'BBBB', 212);
INSERT INTO StockPrice (deal_date, ticker_symbol, stock_price) VALUES ('2025-04-12', 'BBBB', 350);
INSERT INTO StockPrice (deal_date, ticker_symbol, stock_price) VALUES ('2025-04-13', 'BBBB', 800);

SELECT
  deal_date,
  ticker_symbol,
  stock_price,
  CASE WHEN pre_stock_price < stock_price THEN 'up'
       WHEN pre_stock_price > stock_price THEN 'down'
                                          ELSE '-' END
FROM (
  SELECT 
    deal_date,
    ticker_symbol,
    stock_price,
    LAG(stock_price) OVER (PARTITION BY ticker_symbol ORDER BY deal_date) AS pre_stock_price
  FROM StockPrice
);

-- 模範解答
SELECT 
  deal_date,
  ticker_symbol,
  stock_price,
  CASE WHEN LAG(stock_price) OVER w_trend < stock_price THEN 'up'
       WHEN LAG(stock_price) OVER w_trend > stock_price THEN 'down'
                                                        ELSE '-' END
FROM StockPrice
WINDOW w_trend AS (PARTITION BY ticker_symbol ORDER BY deal_date)
