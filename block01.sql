-- SELECT


-- 1. Show the entire `orders` table, including all columns.
select
	*
from
	orders;

-- 2. Show the order number, the client, and the city.
SELECT
	order_id,
	customer,
	city 
FROM
	orders;

-- 3. In which countries are there orders? Each country appears once.
SELECT
	distinct country
FROM
	orders;

-- 4. What products are in each category? Show the category and the product, without duplicates.
SELECT distinct
	category,
	product
FROM
	orders;

-- 5. Show the order number, product, and price. Sort by price (highest first); if prices are equal, sort by order number (lowest first).
SELECT
	order_id,
	product,
	price_eur
FROM
	orders
ORDER BY
	price_eur DESC, order_id;

-- 6. The three most recent orders: number, date, client. Ordered starting with the newest; in the event of identical dates, the one with the higher number comes first.
SELECT
	order_id,
	order_date,
	customer
FROM
	orders
ORDER BY
	order_date DESC,order_id DESC
LIMIT 3

-- 7. Calculate the total for each order. Display the order number and the total, and name the column `total_eur`.
SELECT
	order_id,
	quantity * price_eur AS total_eur
FROM
	orders;

-- 8. The five largest orders by total value: number, product, amount. In the event of a tie in the amount, the one with the lower number comes first.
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

-- 9. The three cheapest items: name and price, with no duplicates, ordered from least to most expensive.
SELECT distinct
	product,
	price_eur
FROM
	orders
ORDER BY
	price_eur
LIMIT 3;

-- 10. Each box holds 2 items. Show the order number and the number of boxes as a fraction: for 3 items, the result should be 1.5.
SELECT
	order_id,
	quantity / 2.0 AS boxes
FROM
	orders;



-- WHERE


-- 1. Orders from Poland (PL): number, product, price.
SELECT
 	order_id,
	product,
	price_eur
FROM
	orders
WHERE 
	country = 'PL';

-- 2. Orders where the price per item is greater than €50: number, product, price.
SELECT
	order_id,
	product,
	price_eur
FROM
	orders
WHERE
	price_eur > 50;

-- 3. All orders with a status other than "delivered": number and status.
SELECT
	order_id,
	status
from
	orders
where
	status <> 'delivered';

-- 4. Candles ordered from Ukraine: order number, customer, product.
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

-- 5. Orders from Poland and Germany (PL, DE) via IN: number, country.
select
	order_id,
	country
from
	orders
where
	country in('PL','DE');

-- 6. Price from €20 to €45 inclusive: item number, product, price.
select
	order_id,
	product,
	price_eur
from
	orders
where
	price_eur between 20 and 45;

-- 7. Orders from November 10 to November 20, 2026, inclusive: by number and date, from oldest to newest; where dates are the same, by number.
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

-- 8. All gift sets: the product name begins with "Gift box." Followed by a number and the item name.
select
	order_id,
	product
from
	orders
where
	product like 'Gift box%';

-- 9. Products that contain "candle" in their name (in any case—both "Candle" and "candle"): order_id and product.
select
	order_id,
	product
from
	orders
where 
	product ilike '%candle%';

-- 10. Ukrainian orders that were returned or cancelled: number, country, status.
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

-- 11. Orders over €60: number and amount.
select
	order_id,
	quantity * price_eur as revenue
from
	orders
where
	quantity * price_eur > 60;



-- NULL


-- 1. Orders without a promo code: number and customer.
select
	order_id,
	customer
from
	orders
where
	promo_code is null;

-- 2. Delivered orders using any promo code: order number and promo code.
select
	order_id,
	promo_code
from
	orders
where
	promo_code is not null
	and
	status = 'delivered';

-- 3. The query is supposed to show orders without a promo code, but it returns an empty result. Fix it:
--
-- SELECT order_id, promo_code
-- FROM orders
-- WHERE promo_code = NULL;
--
select
	order_id,
	promo_code
from
	orders
where
	promo_code is NULL;

-- 4. All orders, excluding BLACK20, along with orders placed without a promo code: order number and promo code.
select
	order_id,
	promo_code
from
	orders
where
	promo_code <> 'BLACK20'
	or
	promo_code is null;
 
-- 5. Order number and promo code; where there is no promo code, display the text "no code".
select
	order_id,
	coalesce(promo_code, 'no code')
from
	orders;
 
--6. Ukrainian orders excluding those using the code BLACK20, as well as orders placed without any promo_code are listed as follows: order number, country, and promo code. 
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
 


-- CASE


-- 1.  Order size by total value: less than €25 is "small," less than €60 is "medium," and anything else is "large." Number and size.
 select
 	order_id,
 	CASE
		WHEN quantity * price_eur < 25 THEN 'small'
		WHEN quantity * price_eur < 60 THEN 'medium'
		ELSE 'large'
		END AS order_size
from
	orders;

-- 2. Region column: "Home" for UA, "Europe" for all others. Number, country, region.
select
	order_id,
	country,
	case
		when country = 'UA' then 'Home'
		else 'Europe'
		end as region
from
	orders;

-- 3. The `has_promo` column: "yes" if a promo code is present, otherwise "no". Includes the number and `has_promo`.
select
	order_id,
	case
		when promo_code is not null then 'yes'
		else 'no'
		end as has_promo
from
	orders;

-- 4. Discounted price: 10% off with code WELCOME10, 15% off with code AUTUMN15; for all others, the price remains unchanged. Item number and new price.
select
	order_id,
	price_eur * case
		when promo_code = 'WELCOME10'  then 0.9
		when promo_code = 'AUTUMN15' then 0.85
		else 1
		end as new_price
from 
	orders;

-- 5. Anything under €20 should be "cheap," between €20 and €60 is "middle," and anything above that is "premium." Right now, "cheap" never appears. Fix this:
--
-- SELECT order_id,
-- CASE WHEN price_eur < 60 THEN 'middle'
-- WHEN price_eur < 20 THEN 'cheap'
-- ELSE 'premium' END AS level
-- FROM orders;
--
SELECT order_id,
	case
		WHEN price_eur < 20 THEN 'cheap'
		WHEN price_eur < 60 THEN 'middle'
		ELSE 'premium' END AS level
from
	orders;

-- 6. Number and status: first 'new', then 'shipped', followed by all others. Within each group, sorted by number.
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
