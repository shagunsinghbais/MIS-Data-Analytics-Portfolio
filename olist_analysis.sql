-- =====================================================================
-- PROJECT:   Olist E-Commerce Sales, Delivery & Customer Analytics (SQL)
-- DATABASE:  olist_ecommerce (MySQL 8.0)
-- SCALE:     448,369 rows across 5 relational tables
-- AUTHOR:    MIS Executive / Junior Data Analyst Portfolio Project
-- =====================================================================

USE olist_ecommerce;

-- =====================================================================
-- PART 1: DATA QUALITY & AUDIT CHECKS
-- =====================================================================

-- Q1. Check duplicate order_ids in orders table
SELECT
    order_id,
    COUNT(*) AS occurrences
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- Q2. Check missing / blank critical values across tables
SELECT
    'orders - blank delivered date' AS check_name,
    SUM(CASE WHEN order_delivered_customer_date IS NULL OR TRIM(order_delivered_customer_date) = '' THEN 1 ELSE 0 END) AS issue_count
FROM orders
UNION ALL
SELECT
    'products - blank category',
    SUM(CASE WHEN product_category_name IS NULL OR TRIM(product_category_name) = '' THEN 1 ELSE 0 END)
FROM products
UNION ALL
SELECT
    'order_items - zero/negative price',
    SUM(CASE WHEN price <= 0 THEN 1 ELSE 0 END)
FROM order_items
UNION ALL
SELECT
    'payments - zero/negative value',
    SUM(CASE WHEN payment_value <= 0 THEN 1 ELSE 0 END)
FROM payments;


-- =====================================================================
-- PART 2: EXECUTIVE KPIs & ORDER OPERATIONS
-- =====================================================================

-- Q3. Executive Headline KPIs (Delivered Orders)
SELECT
    COUNT(DISTINCT o.order_id) AS total_delivered_orders,
    COUNT(DISTINCT c.customer_unique_id) AS unique_customers,
    ROUND(SUM(oi.price + oi.freight_value), 2) AS total_gross_revenue,
    ROUND(SUM(oi.price), 2) AS total_product_sales,
    ROUND(SUM(oi.freight_value), 2) AS total_freight_revenue,
    ROUND(SUM(oi.price + oi.freight_value) / COUNT(DISTINCT o.order_id), 2) AS avg_order_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered';

-- Q4. Order Status Breakdown with % Share (Window Function)
SELECT
    order_status,
    COUNT(*) AS order_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS pct_share
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;


-- =====================================================================
-- PART 3: TIME-SERIES TRENDS (CTE + LAG + RUNNING TOTAL)
-- =====================================================================

-- Q5. Monthly Revenue Trend, MoM Growth % & Running Cumulative Revenue
WITH monthly_rev AS (
    SELECT
        DATE_FORMAT(STR_TO_DATE(o.order_purchase_timestamp, '%Y-%m-%d %H:%i:%s'), '%Y-%m') AS order_month,
        COUNT(DISTINCT o.order_id) AS total_orders,
        ROUND(SUM(oi.price + oi.freight_value), 2) AS monthly_revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY order_month
)
SELECT
    order_month,
    total_orders,
    monthly_revenue,
    LAG(monthly_revenue) OVER (ORDER BY order_month) AS prev_month_revenue,
    ROUND(
        (monthly_revenue - LAG(monthly_revenue) OVER (ORDER BY order_month)) * 100.0
        / NULLIF(LAG(monthly_revenue) OVER (ORDER BY order_month), 0),
        2
    ) AS mom_growth_pct,
    ROUND(SUM(monthly_revenue) OVER (ORDER BY order_month), 2) AS cumulative_revenue
FROM monthly_rev
ORDER BY order_month;


-- =====================================================================
-- PART 4: PRODUCT & REGIONAL PERFORMANCE (MULTI-TABLE JOIN + DENSE_RANK)
-- =====================================================================

-- Q6. Top 10 Product Categories by Revenue
SELECT
    COALESCE(NULLIF(TRIM(p.product_category_name), ''), 'uncategorized') AS category,
    COUNT(DISTINCT oi.order_id) AS orders,
    COUNT(*) AS items_sold,
    ROUND(SUM(oi.price), 2) AS product_revenue,
    ROUND(AVG(oi.price), 2) AS avg_item_price
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY category
ORDER BY product_revenue DESC
LIMIT 10;

-- Q7. Top 3 Categories in Each of the Top 5 States (DENSE_RANK + PARTITION BY)
WITH top_states AS (
    SELECT c.customer_state
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_state
    ORDER BY COUNT(*) DESC
    LIMIT 5
),
state_cat_rev AS (
    SELECT
        c.customer_state,
        COALESCE(NULLIF(TRIM(p.product_category_name), ''), 'uncategorized') AS category,
        ROUND(SUM(oi.price), 2) AS revenue,
        DENSE_RANK() OVER (PARTITION BY c.customer_state ORDER BY SUM(oi.price) DESC) AS rnk
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE o.order_status = 'delivered'
      AND c.customer_state IN (SELECT customer_state FROM top_states)
    GROUP BY c.customer_state, category
)
SELECT
    customer_state,
    rnk,
    category,
    revenue
FROM state_cat_rev
WHERE rnk <= 3
ORDER BY customer_state, rnk;


-- =====================================================================
-- PART 5: OPERATIONS, DELIVERY SLA & CUSTOMER RETENTION
-- =====================================================================

-- Q8. Delivery SLA: Late Delivery Rate % & Avg Delivery Days by State
SELECT
    c.customer_state,
    COUNT(*) AS delivered_orders,
    ROUND(AVG(
        DATEDIFF(
            STR_TO_DATE(o.order_delivered_customer_date, '%Y-%m-%d %H:%i:%s'),
            STR_TO_DATE(o.order_purchase_timestamp, '%Y-%m-%d %H:%i:%s')
        )
    ), 1) AS avg_delivery_days,
    SUM(CASE
        WHEN STR_TO_DATE(o.order_delivered_customer_date, '%Y-%m-%d %H:%i:%s')
           > STR_TO_DATE(o.order_estimated_delivery_date, '%Y-%m-%d %H:%i:%s')
        THEN 1 ELSE 0
    END) AS late_orders,
    ROUND(
        SUM(CASE
            WHEN STR_TO_DATE(o.order_delivered_customer_date, '%Y-%m-%d %H:%i:%s')
               > STR_TO_DATE(o.order_estimated_delivery_date, '%Y-%m-%d %H:%i:%s')
            THEN 1 ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS late_delivery_pct
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND TRIM(o.order_delivered_customer_date) <> ''
GROUP BY c.customer_state
HAVING COUNT(*) >= 500
ORDER BY late_delivery_pct DESC;

-- Q9. Customer Retention: Repeat vs One-Time Buyers
WITH cust_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS order_count
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
)
SELECT
    CASE
        WHEN order_count = 1 THEN 'One-Time Customer'
        ELSE 'Repeat Customer (2+ Orders)'
    END AS customer_type,
    COUNT(*) AS customers,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS pct_share
FROM cust_orders
GROUP BY customer_type;

-- Q10. Payment Method Mix & Average Installments
SELECT
    payment_type,
    COUNT(*) AS payment_transactions,
    ROUND(SUM(payment_value), 2) AS total_payment_value,
    ROUND(SUM(payment_value) * 100.0 / SUM(SUM(payment_value)) OVER (), 2) AS revenue_share_pct,
    ROUND(AVG(payment_installments), 2) AS avg_installments
FROM payments
GROUP BY payment_type
ORDER BY total_payment_value DESC;
