USE olist;

-- One row per delivered order
CREATE OR REPLACE VIEW v_orders AS
WITH items AS (
  SELECT order_id, SUM(price) AS revenue FROM order_items GROUP BY order_id),
rev AS (
  SELECT order_id, AVG(review_score) AS score FROM reviews GROUP BY order_id)
SELECT o.order_id, c.customer_unique_id, c.customer_state,
       DATE(o.order_purchase_timestamp) AS order_date,
       i.revenue, r.score,
       CASE WHEN DATE(o.order_delivered_customer_date)
                 > DATE(o.order_estimated_delivery_date)
            THEN 1 ELSE 0 END AS is_late
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN items i ON i.order_id = o.order_id
LEFT JOIN rev r ON r.order_id = o.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL;

-- One row per delivered item
CREATE OR REPLACE VIEW v_items AS
SELECT i.order_id, i.price,
       COALESCE(t.product_category_name_english, 'unknown') AS category
FROM order_items i
JOIN v_orders o ON o.order_id = i.order_id
LEFT JOIN products p ON p.product_id = i.product_id
LEFT JOIN categories t ON t.product_category_name = p.product_category_name;

-- 1. Late deliveries and review scores
SELECT is_late, COUNT(*) AS orders,
  ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS share_pct,
  ROUND(AVG(score), 2) AS avg_review
FROM v_orders GROUP BY is_late;

-- 2. Repeat-purchase rate
WITH c AS (
  SELECT customer_unique_id, COUNT(*) AS n
  FROM v_orders GROUP BY customer_unique_id)
SELECT ROUND(100 * AVG(n > 1), 2) AS repeat_pct FROM c;

-- 3. Top 10 categories by revenue
SELECT category, ROUND(SUM(price)) AS revenue
FROM v_items GROUP BY category
ORDER BY revenue DESC LIMIT 10;

-- 4. Late rate by state
SELECT customer_state, COUNT(*) AS orders,
       ROUND(100 * AVG(is_late), 2) AS late_pct
FROM v_orders GROUP BY customer_state
HAVING COUNT(*) >= 100 ORDER BY late_pct DESC;