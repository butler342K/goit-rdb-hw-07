-- 1. Order date detailed
SELECT id, date, year(date) AS YYYY, month(date) AS M, day(date) as D FROM orders;