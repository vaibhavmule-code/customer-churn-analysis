CREATE TABLE customer (
    customer_id INT PRIMARY KEY,

    -- Demographics
    age INT,
    age_group VARCHAR(20),
    gender VARCHAR(10),

    -- Purchase Details
    category VARCHAR(50),
    item_purchased VARCHAR(100),
    purchase_amount FLOAT,
    purchase_frequency_days INT,
    previous_purchases INT,

    -- Experience & Behavior
    review_rating FLOAT,
    shipping_type VARCHAR(20),
    discount_applied VARCHAR(5),
    subscription_status VARCHAR(5),

    -- Engineered Features
    churn INT,                -- 0 = Not Churned, 1 = Churned
    revenue_segment VARCHAR(10),
    customer_type VARCHAR(20),
    discount_flag INT,
    subscription_flag INT,
    high_value_customer INT
);

-- Ensure valid churn values
ALTER TABLE customer
ADD CONSTRAINT chk_churn CHECK (churn IN (0,1));

-- Ensure valid ratings
ALTER TABLE customer
ADD CONSTRAINT chk_rating CHECK (review_rating BETWEEN 0 AND 5);