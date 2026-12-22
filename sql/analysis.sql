-- Tata 1mg-inspired pharmacy and diagnostics analytics
-- Portfolio project by Arunaday Gupta | MySQL 8.0+
-- Simulated teaching data, not official Tata 1mg business data.
-- Run after loading the supplied tata1mg_db.sql in MySQL Workbench.

USE tata1mg_db;

-- Q1 | October 2026: business performance
-- Revenue and AOV are calculated over delivered orders only.
SELECT
    COUNT(order_id) AS total_orders,
    SUM(order_status = 'Delivered') AS delivered_orders,
    SUM(CASE WHEN order_status = 'Delivered' THEN order_value ELSE 0 END) AS revenue,
    ROUND(AVG(CASE WHEN order_status = 'Delivered' THEN order_value END), 2) AS aov
FROM orders
WHERE order_datetime >= '2026-10-01'
  AND order_datetime < '2026-11-01';

-- Q2 | Top 10 cities by order volume and share of all orders
-- The denominator includes all cities, not just the top ten.
SELECT
    c.city_name,
    COUNT(o.order_id) AS total_orders,
    ROUND(100.0 * COUNT(o.order_id) / NULLIF((SELECT COUNT(order_id) FROM orders), 0), 2)
        AS pct_share
FROM cities c
JOIN customers cu ON c.city_id = cu.city_id
JOIN orders o ON cu.customer_id = o.customer_id
GROUP BY c.city_name
ORDER BY total_orders DESC, c.city_name
LIMIT 10;

-- Q3 | Express delivery: 60-minute SLA breaches by city
-- Measure elapsed whole minutes for express orders with a delivery timestamp.
WITH express AS (
    SELECT
        c.city_name,
        TIMESTAMPDIFF(MINUTE, o.order_datetime, o.delivered_datetime) AS minutes_taken
    FROM cities c
    JOIN customers cu ON c.city_id = cu.city_id
    JOIN orders o ON cu.customer_id = o.customer_id
    WHERE o.delivery_type = 'Express'
      AND c.has_express = 1
      AND o.delivered_datetime IS NOT NULL
)
SELECT
    city_name,
    COUNT(minutes_taken) AS express_orders,
    SUM(minutes_taken > 60) AS breached,
    ROUND(100.0 * SUM(minutes_taken > 60) / COUNT(minutes_taken), 2)
        AS pct_late_express_orders
FROM express
GROUP BY city_name
ORDER BY pct_late_express_orders DESC, city_name;

-- Q4 | Fever & Cold sales: September-October 2025 vs 2026 by region
-- Include fulfilled items on delivered orders; compare equivalent seasons.
WITH season AS (
    SELECT
        c.region,
        SUM(CASE WHEN YEAR(o.order_datetime) = 2025
            THEN oi.quantity * oi.unit_price ELSE 0 END) AS sales_2025,
        SUM(CASE WHEN YEAR(o.order_datetime) = 2026
            THEN oi.quantity * oi.unit_price ELSE 0 END) AS sales_2026
    FROM cities c
    JOIN customers cu USING (city_id)
    JOIN orders o USING (customer_id)
    JOIN order_items oi USING (order_id)
    JOIN products p USING (product_id)
    WHERE p.category = 'Fever & Cold'
      AND oi.item_status = 'Fulfilled'
      AND o.order_status = 'Delivered'
      AND (
           (o.order_datetime >= '2025-09-01' AND o.order_datetime < '2025-11-01')
        OR (o.order_datetime >= '2026-09-01' AND o.order_datetime < '2026-11-01')
      )
    GROUP BY c.region
)
SELECT
    region,
    ROUND(sales_2025, 2) AS sales_2025,
    ROUND(sales_2026, 2) AS sales_2026,
    ROUND(100.0 * (sales_2026 - sales_2025) / NULLIF(sales_2025, 0), 2) AS yoy_growth_pct
FROM season
ORDER BY yoy_growth_pct DESC, region;

-- Q5 | Fever Panel booking spikes: city-week surveillance since August 2026
-- Only flag >50% growth and at least 15 current-week bookings.
-- Compare consecutive ISO weeks; an absent previous week is not treated as a baseline.
WITH weekly AS (
    SELECT
        c.city_name,
        YEARWEEK(b.booking_datetime, 3) AS yr_wk,
        DATE_SUB(DATE(b.booking_datetime), INTERVAL WEEKDAY(b.booking_datetime) DAY) AS week_start,
        COUNT(b.booking_id) AS bookings
    FROM cities c
    JOIN phlebotomists ph USING (city_id)
    JOIN lab_bookings b USING (phlebotomist_id)
    JOIN lab_tests t USING (test_id)
    WHERE t.test_category = 'Fever Panel'
      AND b.booking_datetime >= '2026-08-01'
    GROUP BY c.city_name, yr_wk, week_start
),
wow AS (
    SELECT
        *,
        LAG(bookings) OVER (PARTITION BY city_name ORDER BY yr_wk) AS prev_week,
        LAG(week_start) OVER (PARTITION BY city_name ORDER BY yr_wk) AS prev_week_start
    FROM weekly
)
SELECT
    city_name,
    yr_wk,
    bookings,
    prev_week,
    ROUND(100.0 * (bookings - prev_week) / NULLIF(prev_week, 0), 2) AS wow_growth_pct
FROM wow
WHERE bookings >= 15
  AND DATEDIFF(week_start, prev_week_start) = 7
  AND (bookings - prev_week) / NULLIF(prev_week, 0) > 0.5
ORDER BY yr_wk, city_name;

-- Q6 | Fever & Cold stockouts: affected orders and unfulfilled units by city
-- Keep city-product pairs affecting at least five distinct orders.
SELECT
    c.city_name,
    p.product_name,
    COUNT(DISTINCT oi.order_id) AS orders_affected,
    SUM(oi.quantity) AS units_lost
FROM cities c
JOIN customers cu USING (city_id)
JOIN orders o USING (customer_id)
JOIN order_items oi USING (order_id)
JOIN products p USING (product_id)
WHERE p.category = 'Fever & Cold'
  AND oi.item_status = 'Out of Stock'
  AND o.order_datetime >= '2026-09-01'
  AND o.order_datetime < '2026-11-01'
GROUP BY c.city_name, p.product_id, p.product_name
HAVING COUNT(DISTINCT oi.order_id) >= 5
ORDER BY orders_affected DESC, c.city_name, p.product_name;

-- Q7 | Top three phlebotomist ranks in each city, including ties
-- Group by unique staff ID to prevent merging people with the same name.
WITH performance AS (
    SELECT
        c.city_name,
        ph.phlebotomist_id,
        ph.phlebotomist_name,
        SUM(b.collection_status = 'Collected') AS collected,
        SUM(b.collection_status = 'Missed') AS missed
    FROM cities c
    JOIN phlebotomists ph USING (city_id)
    JOIN lab_bookings b USING (phlebotomist_id)
    GROUP BY c.city_name, ph.phlebotomist_id, ph.phlebotomist_name
),
ranked AS (
    SELECT
        *,
        DENSE_RANK() OVER (PARTITION BY city_name ORDER BY collected DESC) AS rnk
    FROM performance
)
SELECT city_name, phlebotomist_id, phlebotomist_name, collected, missed, rnk
FROM ranked
WHERE rnk <= 3
ORDER BY city_name, rnk, phlebotomist_id;

-- Q8 | Generic substitution: switching rate and customer savings by category
-- Retain all fulfilled order lines, even when there is no original product.
SELECT
    bought.category,
    COUNT(*) AS total_items,
    SUM(CASE
        WHEN original.brand_type = 'Branded'
         AND bought.brand_type = 'Generic'
         AND original.selling_price > oi.unit_price
        THEN 1 ELSE 0 END) AS switched_items,
    ROUND(100.0 * SUM(CASE
        WHEN original.brand_type = 'Branded'
         AND bought.brand_type = 'Generic'
         AND original.selling_price > oi.unit_price
        THEN 1 ELSE 0 END) / COUNT(*), 2) AS switched_pct,
    ROUND(SUM(CASE
        WHEN original.brand_type = 'Branded'
         AND bought.brand_type = 'Generic'
         AND original.selling_price > oi.unit_price
        THEN (original.selling_price - oi.unit_price) * oi.quantity
        ELSE 0 END), 2) AS customer_savings
FROM order_items oi
JOIN products bought ON bought.product_id = oi.product_id
LEFT JOIN products original ON original.product_id = oi.substituted_from_product_id
WHERE oi.item_status = 'Fulfilled'
GROUP BY bought.category
ORDER BY customer_savings DESC, bought.category;
