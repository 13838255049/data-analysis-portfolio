-- MySQL 8.0 schema for the customer behavior project.
-- Import customer_shopping_behavior.csv into this table, then run the
-- notebook to add age_group and purchase_frequency_days.

CREATE DATABASE IF NOT EXISTS customer_behavior
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_0900_ai_ci;

USE customer_behavior;

CREATE TABLE IF NOT EXISTS customer (
    customer_id INT PRIMARY KEY,
    age INT,
    gender VARCHAR(20),
    item_purchased VARCHAR(50),
    category VARCHAR(30),
    purchase_amount DECIMAL(10, 2),
    location VARCHAR(50),
    size VARCHAR(10),
    color VARCHAR(30),
    season VARCHAR(20),
    review_rating DECIMAL(3, 2),
    subscription_status VARCHAR(10),
    shipping_type VARCHAR(30),
    discount_applied VARCHAR(10),
    promo_code_used VARCHAR(10),
    previous_purchases INT,
    payment_method VARCHAR(30),
    frequency_of_purchases VARCHAR(30),
    age_group VARCHAR(30)
);

