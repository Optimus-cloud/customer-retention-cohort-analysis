-- First purchase per customer
CREATE OR REPLACE VIEW first_purchase_view AS
SELECT
  customer_id,
  MIN(order_date) AS first_order_date
FROM orders
WHERE order_status = 'completed'
GROUP BY customer_id;


-- Cohort data with index
CREATE OR REPLACE VIEW cohort_data_view AS
SELECT
  o.customer_id,
  DATE_TRUNC('month', fp.first_order_date) AS cohort_month,
  DATE_TRUNC('month', o.order_date) AS order_month,
  (
    EXTRACT(YEAR FROM o.order_date) - EXTRACT(YEAR FROM fp.first_order_date)
  ) * 12 +
  (
    EXTRACT(MONTH FROM o.order_date) - EXTRACT(MONTH FROM fp.first_order_date)
  ) AS cohort_index
FROM orders o
JOIN first_purchase_view fp
  ON o.customer_id = fp.customer_id
WHERE o.order_status = 'completed';


-- Final retention view
CREATE OR REPLACE VIEW cohort_retention_view AS
SELECT
  cohort_month,
  cohort_index,
  COUNT(DISTINCT customer_id) AS active_customers
FROM cohort_data_view
GROUP BY cohort_month, cohort_index
ORDER BY cohort_month, cohort_index;

SELECT * FROM cohort_retention_view;
