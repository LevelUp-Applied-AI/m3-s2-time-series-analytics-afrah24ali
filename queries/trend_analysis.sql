WITH daily_stats AS (
  SELECT 
    order_date,
    SUM(oi.quantity * oi.unit_price) as daily_revenue,
    COUNT(DISTINCT o.order_id) as daily_orders
  FROM orders o
  JOIN order_items oi ON o.order_id = oi.order_id
  WHERE o.status = 'completed'
    AND order_date BETWEEN '2025-04-01' AND '2025-04-30'
  GROUP BY 1
  ORDER BY 1
)
SELECT 
  order_date,
  daily_revenue,
  AVG(daily_revenue) OVER (ORDER BY order_date ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) as revenue_7d_ma
FROM daily_stats;