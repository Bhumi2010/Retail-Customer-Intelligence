-- ============================================================
-- Retail Customer Intelligence & Revenue Optimization
-- SQL Analysis
-- ============================================================

-- 1. Customer count
SELECT COUNT(*) AS total_customers
FROM customers;


-- 2. Total revenue
SELECT SUM(purchase_amount) AS total_revenue
FROM customers;


-- 3. Average purchase amount
SELECT AVG(purchase_amount) AS average_purchase_amount
FROM customers;


-- 4. Revenue by product category
SELECT
    category,
    SUM(purchase_amount) AS total_revenue
FROM customers
GROUP BY category
ORDER BY total_revenue DESC;


-- 5. Revenue by customer age group
SELECT
    age_group,
    SUM(purchase_amount) AS total_revenue
FROM customers
GROUP BY age_group
ORDER BY total_revenue DESC;


-- 6. Revenue by customer spending tier
SELECT
    spend_tier,
    SUM(purchase_amount) AS total_revenue
FROM customers
GROUP BY spend_tier
ORDER BY total_revenue DESC;


-- 7. Customer distribution by engagement segment
SELECT
    engagement_segment,
    COUNT(customer_id) AS customer_count
FROM customers
GROUP BY engagement_segment
ORDER BY customer_count DESC;


-- 8. Average purchase amount by engagement segment
SELECT
    engagement_segment,
    AVG(purchase_amount) AS average_purchase_amount
FROM customers
GROUP BY engagement_segment
ORDER BY average_purchase_amount DESC;


-- 9. Average purchase amount by subscription status
SELECT
    subscription_status,
    AVG(purchase_amount) AS average_purchase_amount
FROM customers
GROUP BY subscription_status
ORDER BY average_purchase_amount DESC;


-- 10. Customer distribution by age group and spending tier
SELECT
    age_group,
    spend_tier,
    COUNT(customer_id) AS customer_count
FROM customers
GROUP BY age_group, spend_tier
ORDER BY age_group, spend_tier;


-- 11. Customer distribution by spending tier and engagement
SELECT
    spend_tier,
    engagement_segment,
    COUNT(customer_id) AS customer_count
FROM customers
GROUP BY spend_tier, engagement_segment
ORDER BY spend_tier, engagement_segment;


-- 12. Average purchase value by spending tier and engagement
SELECT
    spend_tier,
    engagement_segment,
    AVG(purchase_amount) AS average_purchase_amount
FROM customers
GROUP BY spend_tier, engagement_segment
ORDER BY spend_tier, engagement_segment;