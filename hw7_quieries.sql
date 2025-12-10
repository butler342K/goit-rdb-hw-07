-- 1. Order date detailed
SELECT id, date, year(date) AS YYYY, month(date) AS M, day(date) as D FROM orders;

-- 2. Order +1day
SELECT id, date, date + INTERVAL 1 DAY AS date_plus_1day FROM orders;

-- 3. Order timestamp
SELECT id, date, UNIX_TIMESTAMP(date) AS timest FROM orders;

-- 4. Orders between 1996-07-10 00:00:00 and 1996-10-08 00:00:00
SELECT COUNT(id) FROM orders WHERE date BETWEEN '1996-07-10  00:00:00' AND '1996-10-08 00:00:00';

-- 5. Orders JSON
SELECT id, date, JSON_OBJECT('id', id, 'date', date) AS json_id_date FROM orders;