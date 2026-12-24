-- =========================================
-- PROJECT 3: E-COMMERCE SQL ANALYSIS
-- =========================================

-- 1. TABLE CREATION
CREATE TABLE ecommerce_orders (
    order_id VARCHAR(20),
    order_date DATE,
    customer_id	VARCHAR(20),
    product	VARCHAR(50),
    quantity INT,
    unit_price NUMERIC(5,2),
    shipping_address VARCHAR(255),
    payment_method VARCHAR(25),
    order_status VARCHAR(25),
    tracking_number	VARCHAR(50),
    items_in_cart INT,
    coupon_code	VARCHAR(50),
    referral_source	VARCHAR(25),
    total_price NUMERIC(6,2)
);

-- 2. DATA IMPORT
    COPY ecommerce_orders
    FROM 'C:\Users\USER\Documents\Project_3_ecommerce_dataset.csv'
    WITH(
        FORMAT csv,
        HEADER true,
        DELIMITER ','
    );


-- 3. SALES PERFORMANCE
-- Question 1: What is the total gross order value?
    SELECT
    SUM(total_price) AS gross_order_value
    FROM ecommerce_orders;
-- The dataset recorded a gross order value of 1,264,761.96 across the 1,200 transactions.

-- Additional Analysis: What is the revenue from Shipped and Delivered orders?
    SELECT
    SUM(total_price) AS shipped_delivered_revenue
    FROM ecommerce_orders
    WHERE order_status IN('Delivered', 'Shipped');

/*Only 488,759.90 of the 1,264,761.96 gross order value comes from orders marked Shipped or Delivered.
This gives us a more focused measure of sales that have progressed beyond pending, cancelled or returned status.*/

-- Question 2: What is the average order value?
    SELECT
    AVG(total_price) AS average_order_value
    FROM ecommerce_orders;
-- The average transaction in the dataset has a total value of approximately 1,053.97.

-- Question 3: Which months generated the highest gross order value?
    SELECT
        DATE_TRUNC('month', order_date) AS sales_month,
    COUNT(order_id) AS total_orders,
    SUM(total_price) AS gross_order_value
    FROM ecommerce_orders
    GROUP BY DATE_TRUNC('month', order_date)
    ORDER BY gross_order_value DESC;
/*June 2024 recorded the highest monthly gross order value at 68,068.54, followed by May 2023 at 63,836.84 and January 2023 at 56,685.75.
Two of the three highest-gross order value months occurred in 2023.*/

-- Additional Analysis: Which month generated the highest revenue from Shipped and Delivered orders?
    SELECT
        DATE_TRUNC('month', order_date) AS sales_month,
    COUNT(order_id) AS total_orders,
    SUM(total_price) AS shipped_delivered_revenue
    FROM ecommerce_orders
    WHERE order_status IN ('Delivered', 'Shipped')
    GROUP BY DATE_TRUNC('month', order_date)
    ORDER BY shipped_delivered_revenue DESC;
-- October 2023 generated the highest revenue from Shipped and Delivered orders, recording 36,899.08 across 28 orders.

-- 4. PRODUCT PERFORMANCE
-- Question 1: Which products generated the most gross order value?
    SELECT
        product,
    COUNT(order_id) AS total_orders,
    SUM(total_price) AS gross_order_value
    FROM ecommerce_orders
    GROUP BY product
    ORDER BY gross_order_value DESC;
/*Chair generated the highest gross order value at 195,620.11, closely followed by Printer at 195,612.61.
Laptop ranked third at 192,126.56, while Phone recorded the lowest gross order value at 151,722.39.*/

-- Additional Analysis: Which products generated the most revenue from Shipped and Delivered orders?
    SELECT
        product,
    COUNT(order_id) AS total_orders,
    SUM(total_price) AS shipped_delivered_revenue
    FROM ecommerce_orders
    WHERE order_status IN ('Delivered', 'Shipped')
    GROUP BY product
    ORDER BY shipped_delivered_revenue DESC;
-- Printer generated the highest revenue from Shipped and Delivered orders at 82,452.14 across 71 orders, followed by Laptop at 80,951.66.

-- Question 2: Which products have the highest sales quantity?
    SELECT
        product,
    SUM(quantity) AS total_quantity_sold
    FROM ecommerce_orders
    GROUP BY product
    ORDER BY total_quantity_sold DESC;
/* Chair had the highest sales quantity at 562 units, while Phone recorded the lowest at 411 units.
Chair also had the highest gross order value, reflecting its strong performance in both units sold and gross order value.
However, it ranked third in revenue from Shipped and Delivered orders. */

-- 5. ORDER PERFORMANCE
-- Question 1: How many order are in each order status?
    SELECT
        order_status,
    COUNT(order_id) AS total_orders
    FROM ecommerce_orders
    GROUP BY order_status
    ORDER BY total_orders DESC;
-- Cancelled orders were the most common status at 250 orders, closely followed by Returned orders at 247, while Delivered orders were the least common at 231.
   
--Question 2: What percentage of orders fall into each order status?
    SELECT
        order_status,
    COUNT(order_id) AS total_orders,
    ROUND(
    COUNT(order_id) * 100.0 /
        (SELECT COUNT(order_id)
         FROM ecommerce_orders), 2) AS percentage 
    FROM ecommerce_orders
    GROUP BY order_status;
-- Orders were fairly evenly distributed across all five statuses, with Cancelled orders representing the largest share at 20.83% and Delivered orders representing the smallest at 19.25%.

--Question 3: Which products have the highest number of cancelled/returned orders?
    SELECT
        product,
    COUNT(order_id) FILTER (WHERE order_status = 'Cancelled') AS cancelled,
    COUNT(order_id) FILTER (WHERE order_status = 'Returned') AS returned
    FROM ecommerce_orders
    GROUP BY product;
-- Cancellation and return patterns differ by product — Chair leads cancellations, while Tablet leads returns.

-- 6. CUSTOMER BEHAVIOUR

-- Question 1. How many customers placed more than one order?
    SELECT
        COUNT(*) AS repeat_customers
    FROM 
    (SELECT 
        customer_id,
    COUNT(order_id) AS order_count
    FROM ecommerce_orders
    GROUP BY customer_id
    HAVING COUNT(order_id) > 1
    ) AS customer_orders;
-- The dataset contains 1,189 unique customers, with only 11 placing more than one order, indicating that repeat customers make up a small portion of the customer base.

-- Question 2. What is the average number of orders placed per customer?
    SELECT
        ROUND(
        AVG(order_count::NUMERIC), 2) AS average_order_per_customer
    FROM
        (SELECT
        customer_id,
    COUNT(order_id) AS order_count
    FROM ecommerce_orders
    GROUP BY customer_id
    ) AS customer_orders;
-- Customers placed an average of 1.01 orders each, reflecting the low level of repeat purchasing in this dataset.

-- 7. PAYMENT METHOD
-- Question 1. Which payment methods are used most frequently?
    SELECT
        payment_method,
    COUNT(order_id) AS order_count
    FROM ecommerce_orders
    GROUP BY payment_method
    ORDER BY order_count DESC;
-- Online payments were the most frequently used at 258 orders, while Gift Card was the least used at 230, with only a 28-order difference across all payment methods.

-- Question 2. Which payment methods generated the most gross order value?
    SELECT
        payment_method,
    SUM(total_price) AS gross_order_value
    FROM ecommerce_orders
    GROUP BY payment_method 
    ORDER BY gross_order_value DESC;
-- Credit Card generated the highest gross order value at 263,847.63, while Debit Card generated the lowest at 232,361.18.

-- Additional Analysis: Which payment methods generated the most revenue from Shipped and Delivered orders?
    SELECT
        payment_method,
    SUM(total_price) AS shipped_delivered_revenue
    FROM ecommerce_orders
    WHERE order_status IN ('Delivered', 'Shipped')
    GROUP BY payment_method 
    ORDER BY shipped_delivered_revenue DESC;
-- Online payments generated the highest revenue from Shipped and Delivered orders, recording 123,570.92, while Credit Card payments generated the lowest at 87,571.26.


-- Question 3. What is the average order value for each payment method?
    SELECT 
        payment_method,
    ROUND(AVG(total_price)) AS average_order_value
    FROM ecommerce_orders
    GROUP BY payment_method
    ORDER BY average_order_value DESC;
-- Credit Card orders had the highest average order value at 1,128, while Debit Card orders had the lowest at 1,002.

-- 8. REFERRAL SOURCES
-- Question 1. Which referral sources generate the most orders?
    SELECT
        referral_source,
    COUNT(order_id) AS order_count
    FROM ecommerce_orders
    GROUP BY referral_source
    ORDER BY order_count DESC;
-- Instagram is the most common referral source with 259 orders, while Referral is the least common with 222 orders.

-- Question 2. Which referral sources generate the most gross order value?
    SELECT 
        referral_source,
    SUM(total_price) AS gross_order_value
    FROM ecommerce_orders
    GROUP BY referral_source
    ORDER BY gross_order_value DESC;
-- Instagram generated the highest revenue at 275,285.45, while Referral generates the lowest at 226,815.58.

-- Additional Analysis: Which referral source generated the most revenue from Shipped and Delivered orders?
 SELECT 
        referral_source,
    SUM(total_price) AS shipped_delivered_revenue
    FROM ecommerce_orders
    WHERE order_status IN ('Delivered', 'Shipped')
    GROUP BY referral_source
    ORDER BY shipped_delivered_revenue DESC;
-- Referral generated the highest revenue from Shipped and Delivered orders at 58,417.01, while Email generated the lowest at 35,594.15.

-- Question 3. What is the average order value for each referral source?
    SELECT 
        referral_source,
    ROUND(AVG(total_price), 2) AS average_order_value
    FROM ecommerce_orders
    GROUP BY referral_source
    ORDER BY average_order_value DESC;
-- Facebook has the highest average order value at 1,098.29, while Referral has the lowest at 1,021.69.
