-- Query 1: Revenue, orders and units by category (exported as ecommerce_revenue_by_category.csv)
SELECT product_category,
       COUNT(*) AS orders,
       SUM(quantity) AS units_sold,
       ROUND(SUM(total_order_value), 2) AS revenue,
       ROUND(AVG(total_order_value), 2) AS avg_order_value
FROM info50954_analytics.ecommerce
GROUP BY product_category
ORDER BY revenue DESC;

-- Query 2: Totals
SELECT COUNT(*) AS total_orders,
       SUM(quantity) AS total_units,
       ROUND(SUM(total_order_value), 2) AS total_revenue,
       ROUND(AVG(total_order_value), 2) AS overall_avg_order
FROM info50954_analytics.ecommerce;

-- Query 3: Orders by number of items
SELECT quantity,
       COUNT(*) AS orders
FROM info50954_analytics.ecommerce
GROUP BY quantity
ORDER BY quantity;

-- Query 4: Revenue per unit by category
SELECT product_category,
       COUNT(*) AS orders,
       SUM(quantity) AS units_sold,
       ROUND(SUM(total_order_value), 2) AS revenue,
       ROUND(SUM(total_order_value) / SUM(quantity), 2) AS revenue_per_unit
FROM info50954_analytics.ecommerce
GROUP BY product_category
ORDER BY revenue DESC;
