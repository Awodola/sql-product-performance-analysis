/* 
Purpose:
Aggregates transactional sales data to produce a customer-level analytics dataset
used for segmentation, value assessment, and behavioral analysis.
*/

WITH cte_customer_info AS
(
    SELECT
        c.customer_key                              AS customer_key,
        c.customer_number                           AS customer_number,
        CONCAT(first_name, ' ', last_name)          AS full_name,
        country                                     AS country,
        marital_status                              AS marital_status,
        gender                                      AS gender,
        DATEDIFF(YEAR, birthdate, GETDATE())        AS age,
        order_number                                AS order_number,
        product_key                                 AS product_key,
        order_date                                  AS order_date,
        sales_amount                                AS sales_amount,
        quantity                                    AS quantity,
        price                                       AS price
    FROM dbo.[gold.fact_sales] s
    LEFT JOIN dbo.[gold.dim_customers] c
           ON s.customer_key = c.customer_key
    WHERE c.customer_key IS NOT NULL
),
cte_customer_aggregation AS
(
    SELECT
        customer_key                                AS customer_key,
        customer_number                             AS customer_number,
        full_name                                   AS full_name,
        MAX(country)                                AS country,
        MAX(marital_status)                         AS marital_status,
        MAX(gender)                                 AS gender,
        MAX(age)                                    AS age,
        MAX(order_number)                           AS order_number,
        COUNT(DISTINCT order_number)                AS total_order,
        COUNT(product_key)                          AS total_product,
        MIN(order_date)                             AS first_order,
        MAX(order_date)                             AS last_order,
        DATEDIFF(MONTH, MIN(order_date), MAX(order_date)) AS lifespan,
        SUM(sales_amount)                           AS total_sales,
        COUNT(quantity)                             AS total_quantity_purchase
    FROM cte_customer_info
    GROUP BY
        customer_key,
        customer_number,
        full_name
)
SELECT
    customer_key,
    customer_number,
    full_name,
    age,
    CASE 
        WHEN age < 20             THEN 'Below 20'
        WHEN age BETWEEN 20 AND 29 THEN '20-29'
        WHEN age BETWEEN 30 AND 39 THEN '30-39'
        WHEN age BETWEEN 40 AND 49 THEN '40-49'
        ELSE 'Above 50'
    END                                             AS age_range,
    CASE 
        WHEN lifespan >= 12 AND total_sales >  5000 THEN 'VIP'
        WHEN lifespan >= 12 AND total_sales <= 5000 THEN 'Regular'
        ELSE 'New'
    END                                             AS category,
    country,
    marital_status,
    gender,
    last_order,
    DATEDIFF(MONTH, last_order, GETDATE())          AS recency,
    order_number,
    total_order,
    total_product,
    total_sales,
    total_quantity_purchase,
    lifespan,
    CASE 
        WHEN total_order = 0 THEN 0
        ELSE total_sales / total_order
    END                                             AS AOV,
    CASE 
        WHEN lifespan = 0 THEN total_sales
        ELSE total_sales / lifespan
    END                                             AS AMS
FROM cte_customer_aggregation;
