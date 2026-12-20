select
	*
from
	orders;

SELECT
 order_id,
 customer,
 city 
FROM
 orders;

SELECT
 distinct country
FROM
 orders;

SELECT distinct
 category,
 product
FROM
 orders;

SELECT
 order_id,
 product,
 price_eur
FROM
 orders
ORDER BY
 price_eur DESC, order_id;

SELECT
 order_id,
 order_date,
 customer
FROM
 orders
ORDER BY
 order_date DESC,order_id DESC
LIMIT 3

SELECT
 order_id,
 quantity * price_eur AS total_eur
FROM
 orders;

SELECT
 order_id,
 product,
 quantity * price_eur AS revenue
FROM
 orders
ORDER BY
 revenue DESC,
 order_id
LIMIT 5

SELECT distinct
 product,
 price_eur
FROM
 orders
ORDER BY
 price_eur
LIMIT 3;

SELECT
 order_id,
 quantity / 2.0 AS boxes
FROM
 orders;

SELECT
 order_id,
 product,
 price_eur
FROM
 orders
WHERE 
 country = 'PL';

SELECT
 order_id,
 product,
 price_eur
FROM
 orders
WHERE
 price_eur > 50;

SELECT
 order_id,
 status
from
 orders
where
 status <> 'delivered';

select
 order_id,
 customer,
 product
from
 orders
where
 country = 'UA'
 and
 category = 'candles';

select
 order_id,
 country
from
 orders
where
 country in('PL','DE');

select
 order_id,
 product,
 price_eur
from
 orders
where
 price_eur between 20 and 45;

select
 order_id,
 order_date
from
 orders
where 
 order_date between '2026-11-10' and '2026-11-20'
order by
 order_date,
 order_id;

select
 order_id,
 product
from
 orders
where
 product like 'Gift box%';

select
 order_id,
 product
from
 orders
where 
 product ilike '%candle%';

select
 order_id,
 country,
 status
from
 orders
where 
 country = 'UA'
 and
 status in('returned', 'cancelled');

select
 order_id,
 quantity * price_eur as revenue
from
 orders
where
 quantity * price_eur > 60;

select
 order_id,
 customer
from
 orders
where
 promo_code is null;

select
 order_id,
 promo_code
from
 orders
where
 promo_code is not null
 and
 status = 'delivered';

SELECT order_id, promo_code
FROM orders
WHERE promo_code is NULL;

select
 order_id,
 promo_code
from
 orders
where
 promo_code <> 'BLACK20'
 or
 promo_code is null;
 
 select
 order_id,
 coalesce(promo_code, 'no code')
from
 orders;
 
 select
 order_id,
 country,
 promo_code
from
 orders
where
 country = 'UA'
 and
 (promo_code <> 'BLACK20'
 or
 promo_code is null);
 
 SELECT order_id,
  CASE
    WHEN quantity * price_eur < 25 THEN 'small'
    WHEN quantity * price_eur < 60 THEN 'medium'
    ELSE 'large'
  END AS order_size
FROM orders;

select
 order_id,
 country,
 case
  when country = 'UA' then 'Home'
  else 'Europe'
  end as region
from
 orders;

select
 order_id,
 case
  when promo_code is not null then 'yes'
  else 'no'
  end as has_promo
from
 orders;

select
 order_id,
 price_eur *
  case
   when promo_code = 'WELCOME10'  then 0.9
   when promo_code = 'AUTUMN15' then 0.85
  else 1
  end as new_price
from 
 orders;

SELECT order_id,
  CASE
WHEN price_eur < 20 THEN 'cheap'
WHEN price_eur < 60 THEN 'middle'
       ELSE 'premium' END AS level
FROM orders;

select
 order_id,
 status
from
 orders
order by
 case
  when status = 'new' then 1
  when status = 'shipped' then 2
  else 3
  end;


