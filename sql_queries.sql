-- ============================================================================
-- Sales Dashboard Analysis | SQL Validation Queries
-- ============================================================================
-- Table Assumption: sales_data
--   Columns: order_id, order_date, customer_id, customer_name, region,
--            category, sub_category, sales, profit, quantity
-- ============================================================================


-- 1. Overall Sales KPIs Validation
-- ----------------------------------------------------------------------------
SELECT
    ROUND(SUM(sales), 2)                                          AS total_sales,
    ROUND(SUM(profit), 2)                                         AS total_profit,
    ROUND((SUM(profit) * 100.0) / NULLIF(SUM(sales), 0), 2)       AS profit_margin_pct,
    COUNT(DISTINCT order_id)                                      AS total_orders,
    SUM(quantity)                                                 AS total_quantity_sold,
    ROUND(SUM(sales) / NULLIF(COUNT(DISTINCT order_id), 0), 2)    AS average_order_value,
    COUNT(DISTINCT customer_id)                                   AS unique_customers
FROM sales_data;


-- 2. Year-over-Year (YoY) Sales & Profit Growth Validation
-- ----------------------------------------------------------------------------
WITH yearly_summary AS (
    SELECT
        EXTRACT(YEAR FROM order_date) AS order_year,
        SUM(sales)                    AS total_sales,
        SUM(profit)                   AS total_profit
    FROM sales_data
    GROUP BY EXTRACT(YEAR FROM order_date)
)
SELECT
    order_year,
    ROUND(total_sales, 2)  AS total_sales,
    ROUND(LAG(total_sales) OVER (ORDER BY order_year), 2) AS sales_ly,
    ROUND(
        (total_sales - LAG(total_sales) OVER (ORDER BY order_year)) * 100.0
        / NULLIF(LAG(total_sales) OVER (ORDER BY order_year), 0),
        2
    ) AS sales_yoy_growth_pct,
    ROUND(total_profit, 2) AS total_profit,
    ROUND(
        (total_profit - LAG(total_profit) OVER (ORDER BY order_year)) * 100.0
        / NULLIF(LAG(total_profit) OVER (ORDER BY order_year), 0),
        2
    ) AS profit_yoy_growth_pct
FROM yearly_summary
ORDER BY order_year;


-- 3. Category & Sub-Category Profitability
-- ----------------------------------------------------------------------------
SELECT
    category,
    sub_category,
    COUNT(DISTINCT order_id)                                AS total_orders,
    SUM(quantity)                                           AS total_quantity_sold,
    ROUND(SUM(sales), 2)                                    AS total_sales,
    ROUND(SUM(profit), 2)                                   AS total_profit,
    ROUND((SUM(profit) * 100.0) / NULLIF(SUM(sales), 0), 2) AS profit_margin_pct
FROM sales_data
GROUP BY category, sub_category
ORDER BY category, total_profit DESC;


-- 4. Regional Performance
-- ----------------------------------------------------------------------------
SELECT
    region,
    COUNT(DISTINCT customer_id)                             AS unique_customers,
    COUNT(DISTINCT order_id)                                AS total_orders,
    SUM(quantity)                                           AS total_quantity_sold,
    ROUND(SUM(sales), 2)                                    AS total_sales,
    ROUND(SUM(profit), 2)                                   AS total_profit,
    ROUND((SUM(profit) * 100.0) / NULLIF(SUM(sales), 0), 2) AS profit_margin_pct
FROM sales_data
GROUP BY region
ORDER BY total_sales DESC;


-- 5. Monthly Sales Trends
-- ----------------------------------------------------------------------------
SELECT
    EXTRACT(YEAR FROM order_date)                           AS order_year,
    EXTRACT(MONTH FROM order_date)                          AS order_month,
    COUNT(DISTINCT order_id)                                AS total_orders,
    ROUND(SUM(sales), 2)                                    AS total_sales,
    ROUND(SUM(profit), 2)                                   AS total_profit,
    ROUND((SUM(profit) * 100.0) / NULLIF(SUM(sales), 0), 2) AS profit_margin_pct
FROM sales_data
GROUP BY
    EXTRACT(YEAR FROM order_date),
    EXTRACT(MONTH FROM order_date)
ORDER BY order_year, order_month;


-- 6. Top 10 Customers by Total Sales
-- ----------------------------------------------------------------------------
SELECT
    customer_id,
    customer_name,
    COUNT(DISTINCT order_id)                                AS total_orders,
    SUM(quantity)                                           AS total_quantity_sold,
    ROUND(SUM(sales), 2)                                    AS total_sales,
    ROUND(SUM(profit), 2)                                   AS total_profit,
    ROUND((SUM(profit) * 100.0) / NULLIF(SUM(sales), 0), 2) AS profit_margin_pct
FROM sales_data
GROUP BY customer_id, customer_name
ORDER BY total_sales DESC
LIMIT 10;
