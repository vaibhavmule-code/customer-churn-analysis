-- Q1: Total revenue by gender
SELECT gender, SUM(purchase_amount) AS revenue
FROM customer
GROUP BY gender;


-- Q2: Customers using discount but spending above average
SELECT customer_id, purchase_amount 
FROM customer 
WHERE discount_applied = 'Yes' 
AND purchase_amount >= (SELECT AVG(purchase_amount) FROM customer);


-- Q3: Top 5 products by average review rating
SELECT item_purchased, 
       ROUND(AVG(review_rating::numeric),2) AS avg_rating
FROM customer
GROUP BY item_purchased
ORDER BY avg_rating DESC
LIMIT 5;


-- Q4: Average purchase amount by shipping type
SELECT shipping_type, 
       ROUND(AVG(purchase_amount),2) AS avg_purchase
FROM customer
WHERE shipping_type IN ('Standard','Express')
GROUP BY shipping_type;


-- Q5: Subscription vs non-subscription analysis
SELECT subscription_status,
       COUNT(customer_id) AS total_customers,
       ROUND(AVG(purchase_amount),2) AS avg_spend,
       ROUND(SUM(purchase_amount),2) AS total_revenue
FROM customer
GROUP BY subscription_status
ORDER BY total_revenue DESC;


-- Q6: Products with highest discount usage
SELECT item_purchased,
       ROUND(100.0 * SUM(CASE WHEN discount_applied = 'Yes' THEN 1 ELSE 0 END) 
       / COUNT(*),2) AS discount_rate
FROM customer
GROUP BY item_purchased
ORDER BY discount_rate DESC
LIMIT 5;


-- Q7: Customer segmentation (New / Returning / Loyal)
WITH customer_type AS (
    SELECT customer_id,
           CASE 
               WHEN previous_purchases = 1 THEN 'New'
               WHEN previous_purchases BETWEEN 2 AND 10 THEN 'Returning'
               ELSE 'Loyal'
           END AS customer_segment
    FROM customer
)
SELECT customer_segment, COUNT(*) AS total_customers
FROM customer_type
GROUP BY customer_segment;


-- Q8: Top 3 products in each category
WITH ranked_items AS (
    SELECT category,
           item_purchased,
           COUNT(*) AS total_orders,
           ROW_NUMBER() OVER (
               PARTITION BY category 
               ORDER BY COUNT(*) DESC
           ) AS rank
    FROM customer
    GROUP BY category, item_purchased
)
SELECT *
FROM ranked_items
WHERE rank <= 3;


-- Q9: Repeat buyers vs subscription
SELECT subscription_status,
       COUNT(customer_id) AS repeat_buyers
FROM customer
WHERE previous_purchases > 5
GROUP BY subscription_status;


-- Q10: Revenue by age group
SELECT age_group,
       SUM(purchase_amount) AS total_revenue
FROM customer
GROUP BY age_group
ORDER BY total_revenue DESC;


-- Q11: Overall churn rate
SELECT 
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(100.0 * SUM(churn) / COUNT(*), 2) AS churn_rate
FROM customer;


-- Q12: Churn rate by age group
SELECT age_group,
       COUNT(*) AS total_customers,
       SUM(churn) AS churned,
       ROUND(100.0 * SUM(churn)/COUNT(*),2) AS churn_rate
FROM customer
GROUP BY age_group
ORDER BY churn_rate DESC;


-- Q13: Churn rate by subscription status
SELECT subscription_status,
       COUNT(*) AS total_customers,
       SUM(churn) AS churned,
       ROUND(100.0 * SUM(churn)/COUNT(*),2) AS churn_rate
FROM customer
GROUP BY subscription_status;


-- Q14: Churn vs purchase frequency
SELECT 
    CASE 
        WHEN purchase_frequency_days <= 30 THEN 'Frequent'
        ELSE 'Occasional'
    END AS frequency_type,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned,
    ROUND(100.0 * SUM(churn)/COUNT(*),2) AS churn_rate
FROM customer
GROUP BY frequency_type;


-- Q15: Churn vs review rating (customer satisfaction)
SELECT 
    CASE 
        WHEN review_rating >= 4 THEN 'High Rating'
        WHEN review_rating >= 3 THEN 'Medium Rating'
        ELSE 'Low Rating'
    END AS rating_group,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned,
    ROUND(100.0 * SUM(churn)/COUNT(*),2) AS churn_rate
FROM customer
GROUP BY rating_group
ORDER BY churn_rate DESC;