SELECT 
    COUNT(transaction_id) AS total_orders,
    ROUND(SUM(transaction_qty * unit_price), 2) AS total_revenue
FROM Sales;

-- Query 2: Store Location Performance
SELECT 
    store_location,
    COUNT(transaction_id) AS total_orders,
    ROUND(SUM(transaction_qty * unit_price), 2) AS store_revenue,
    ROUND(SUM(transaction_qty * unit_price) / COUNT(transaction_id), 2) AS avg_order_value
FROM sales
GROUP BY store_location
ORDER BY store_revenue DESC;

-- Query 3: Top 5 Product Categories
SELECT 
    product_category,
    SUM(transaction_qty) AS total_units_sold,
    ROUND(SUM(transaction_qty * unit_price), 2) AS category_revenue
FROM sales
GROUP BY product_category
ORDER BY category_revenue DESC
LIMIT 5;

-- Query 4: Hourly Traffic & Revenue (Peak Rush Hours)
SELECT 
    SUBSTR(transaction_time, 1, 2) AS hour_of_day,
    COUNT(transaction_id) AS total_orders,
    ROUND(SUM(transaction_qty * unit_price), 2) AS hourly_revenue
FROM sales
GROUP BY hour_of_day
ORDER BY hourly_revenue DESC;

-- Query 5: Morning vs. Afternoon vs. Evening Shift Performance
SELECT 
    CASE 
        WHEN CAST(SUBSTR(transaction_time, 1, 2) AS INTEGER) BETWEEN 6 AND 11 THEN 'Morning Rush (6am-11am)'
        WHEN CAST(SUBSTR(transaction_time, 1, 2) AS INTEGER) BETWEEN 12 AND 16 THEN 'Afternoon (12pm-4pm)'
        ELSE 'Evening (5pm+)'
    END AS daypart,
    COUNT(transaction_id) AS total_orders,
    ROUND(SUM(transaction_qty * unit_price), 2) AS shift_revenue,
    ROUND(SUM(transaction_qty * unit_price) * 100.0 / (SELECT SUM(transaction_qty * unit_price) FROM sales), 1) AS revenue_share_pct
FROM sales
GROUP BY daypart
ORDER BY shift_revenue DESC;

-- Query 6: Monthly Sales & Order Growth
SELECT 
    SUBSTR(transaction_date, 4, 2) AS month_num,
    COUNT(transaction_id) AS total_orders,
    ROUND(SUM(transaction_qty * unit_price), 2) AS monthly_revenue
FROM sales
GROUP BY month_num
ORDER BY month_num ASC;

-- Query 7: Month-over-Month (MoM) Revenue Growth Rate
WITH monthly_sales AS (
    SELECT 
        SUBSTR(transaction_date, 4, 2) AS month_num,
        ROUND(SUM(transaction_qty * unit_price), 2) AS current_revenue
    FROM sales
    GROUP BY month_num
)
SELECT 
    month_num,
    current_revenue,
    LAG(current_revenue) OVER (ORDER BY month_num) AS previous_month_revenue,
    ROUND(
        (current_revenue - LAG(current_revenue) OVER (ORDER BY month_num)) * 100.0 / 
        LAG(current_revenue) OVER (ORDER BY month_num), 
    2) AS mom_growth_pct
FROM monthly_sales
ORDER BY month_num ASC;

-- Query 8: Top 3 Revenue-Generating Products per Store Location
WITH product_rankings AS (
    SELECT 
        store_location,
        product_type,
        ROUND(SUM(transaction_qty * unit_price), 2) AS product_revenue,
        RANK() OVER (
            PARTITION BY store_location 
            ORDER BY SUM(transaction_qty * unit_price) DESC
        ) AS store_rank
    FROM sales
    GROUP BY store_location, product_type
)
SELECT 
    store_location,
    store_rank,
    product_type,
    product_revenue
FROM product_rankings
WHERE store_rank <= 3
ORDER BY store_location, store_rank;







