-- STEP 1: Find each customer's FIRST purchase date using ROW_NUMBER
WITH first_purchases AS (
  SELECT 
    customer_id,
    order_date,
    ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date) as purchase_number
  FROM orders
  -- Remove status filter for now
),
-- STEP 2: Get cohort month (first purchase month)
cohorts AS (
  SELECT 
    customer_id,
    DATE_TRUNC('month', order_date) as cohort_month
  FROM first_purchases 
  WHERE purchase_number = 1  -- Only first purchase per customer
),
-- STEP 3: Count customers per cohort
cohort_sizes AS (
  SELECT 
    cohort_month, 
    COUNT(DISTINCT customer_id) as cohort_size
  FROM cohorts 
  GROUP BY cohort_month
)
SELECT * FROM cohort_sizes ORDER BY cohort_month;