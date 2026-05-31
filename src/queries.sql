-- ============================================================
-- RETAIL SALES DATA ANALYSIS — SQL Query Collection
-- Author: Harshita Rawal
-- Database: MySQL / SQLite compatible
-- ============================================================

-- ─── TABLE CREATION ──────────────────────────────────────────
CREATE TABLE IF NOT EXISTS retail_sales (
    order_id        VARCHAR(20) PRIMARY KEY,
    customer_id     VARCHAR(20),
    customer_name   VARCHAR(100),
    region          VARCHAR(50),
    city            VARCHAR(100),
    category        VARCHAR(100),
    product_name    VARCHAR(100),
    channel         VARCHAR(50),
    payment_method  VARCHAR(50),
    order_date      DATE,
    quantity        INT,
    unit_price      DECIMAL(12,2),
    discount_pct    DECIMAL(5,2),
    discount_amount DECIMAL(12,2),
    total_revenue   DECIMAL(12,2),
    is_returned     TINYINT(1)
);

-- ─── KPI QUERIES ─────────────────────────────────────────────

-- 1. Overall KPIs
SELECT
    COUNT(DISTINCT order_id)                             AS total_orders,
    COUNT(DISTINCT customer_id)                          AS unique_customers,
    ROUND(SUM(total_revenue), 2)                         AS total_revenue,
    ROUND(AVG(total_revenue), 2)                         AS avg_order_value,
    ROUND(SUM(quantity), 0)                              AS total_units_sold,
    ROUND(AVG(is_returned) * 100, 2)                     AS return_rate_pct,
    ROUND(SUM(discount_amount), 2)                       AS total_discounts
FROM retail_sales;

-- 2. Revenue by Category (sorted)
SELECT
    category,
    COUNT(order_id)                              AS total_orders,
    SUM(quantity)                                AS units_sold,
    ROUND(SUM(total_revenue), 2)                 AS revenue,
    ROUND(AVG(total_revenue), 2)                 AS avg_order_value,
    ROUND(AVG(discount_pct), 2)                  AS avg_discount_pct
FROM retail_sales
GROUP BY category
ORDER BY revenue DESC;

-- 3. Monthly Revenue Trend
SELECT
    YEAR(order_date)                             AS year,
    MONTH(order_date)                            AS month,
    DATE_FORMAT(order_date, '%b %Y')             AS period,
    ROUND(SUM(total_revenue), 2)                 AS monthly_revenue,
    COUNT(DISTINCT order_id)                     AS orders,
    ROUND(AVG(total_revenue), 2)                 AS aov
FROM retail_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;

-- 4. Revenue by Region
SELECT
    region,
    ROUND(SUM(total_revenue), 2)                 AS revenue,
    COUNT(order_id)                              AS orders,
    COUNT(DISTINCT customer_id)                  AS customers,
    ROUND(AVG(total_revenue), 2)                 AS aov
FROM retail_sales
GROUP BY region
ORDER BY revenue DESC;

-- 5. Top 10 Products by Revenue
SELECT
    product_name,
    category,
    SUM(quantity)                                AS units_sold,
    ROUND(SUM(total_revenue), 2)                 AS revenue,
    ROUND(AVG(unit_price), 2)                    AS avg_price
FROM retail_sales
GROUP BY product_name, category
ORDER BY revenue DESC
LIMIT 10;

-- 6. Channel Performance
SELECT
    channel,
    COUNT(order_id)                              AS orders,
    ROUND(SUM(total_revenue), 2)                 AS revenue,
    ROUND(AVG(total_revenue), 2)                 AS aov,
    ROUND(AVG(is_returned) * 100, 2)             AS return_rate
FROM retail_sales
GROUP BY channel
ORDER BY revenue DESC;

-- 7. Payment Method Breakdown
SELECT
    payment_method,
    COUNT(order_id)                              AS orders,
    ROUND(SUM(total_revenue), 2)                 AS revenue,
    ROUND(AVG(discount_pct), 2)                  AS avg_discount
FROM retail_sales
GROUP BY payment_method
ORDER BY revenue DESC;

-- 8. Customer Purchase Frequency Segmentation
SELECT
    customer_id,
    COUNT(order_id)                              AS order_count,
    ROUND(SUM(total_revenue), 2)                 AS total_spent,
    ROUND(AVG(total_revenue), 2)                 AS avg_order_value,
    CASE
        WHEN COUNT(order_id) >= 5 THEN 'VIP'
        WHEN COUNT(order_id) BETWEEN 3 AND 4 THEN 'Loyal'
        WHEN COUNT(order_id) = 2 THEN 'Returning'
        ELSE 'One-Time'
    END AS customer_segment
FROM retail_sales
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 20;

-- 9. Return Rate by Category
SELECT
    category,
    COUNT(order_id)                              AS orders,
    SUM(is_returned)                             AS returns,
    ROUND(AVG(is_returned) * 100, 2)             AS return_rate_pct,
    ROUND(SUM(CASE WHEN is_returned = 1 THEN total_revenue ELSE 0 END), 2) AS lost_revenue
FROM retail_sales
GROUP BY category
ORDER BY return_rate_pct DESC;

-- 10. Quarter-over-Quarter Revenue Growth
WITH quarterly AS (
    SELECT
        YEAR(order_date)  AS yr,
        QUARTER(order_date) AS qtr,
        SUM(total_revenue) AS revenue
    FROM retail_sales
    GROUP BY yr, qtr
)
SELECT
    yr,
    qtr,
    ROUND(revenue, 2)  AS revenue,
    ROUND(LAG(revenue) OVER (ORDER BY yr, qtr), 2) AS prev_quarter_revenue,
    ROUND((revenue - LAG(revenue) OVER (ORDER BY yr, qtr)) /
          LAG(revenue) OVER (ORDER BY yr, qtr) * 100, 2) AS qoq_growth_pct
FROM quarterly
ORDER BY yr, qtr;

-- 11. City-Level Heatmap Data
SELECT
    city,
    region,
    ROUND(SUM(total_revenue), 2)  AS revenue,
    COUNT(DISTINCT customer_id)   AS customers
FROM retail_sales
GROUP BY city, region
ORDER BY revenue DESC
LIMIT 15;

-- 12. Discount Effectiveness Analysis
SELECT
    discount_pct,
    COUNT(order_id)               AS orders,
    ROUND(AVG(quantity), 2)       AS avg_qty,
    ROUND(AVG(total_revenue), 2)  AS avg_revenue,
    ROUND(AVG(is_returned)*100,2) AS return_rate
FROM retail_sales
GROUP BY discount_pct
ORDER BY discount_pct;
