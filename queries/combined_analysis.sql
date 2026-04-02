WITH monthly_by_category AS (
  SELECT 
    DATE_TRUNC('month', o.order_date) as month,
    p.category,
    SUM(oi.quantity * oi.unit_price) as revenue
  FROM orders o
  JOIN order_items oi ON o.order_id = oi.order_id
  JOIN products p ON oi.product_id = p.product_id
  WHERE o.status = 'completed'
  GROUP BY 1,2
)
SELECT 
  month,
  category,
  revenue,
  -- Total revenue that month (across all categories)
  SUM(revenue) OVER (PARTITION BY month) as total_monthly_revenue,
  -- My share of total
  revenue / SUM(revenue) OVER (PARTITION BY month) * 100 as revenue_share_pct,
  -- 3-month moving average
  AVG(revenue) OVER (PARTITION BY category ORDER BY month ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) as category_3m_ma
FROM monthly_by_category
ORDER BY month, revenue DESC;