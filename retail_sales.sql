USE retail_sales;

SELECT 
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
    FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_SCHEMA='retail_sales'
    ORDER BY TABLE_NAME,
    ORDINAL_POSITION;
    
    SELECT
    TABLE_NAME,
    GROUP_CONCAT(
        COLUMN_NAME
        ORDER BY ORDINAL_POSITION
        SEPARATOR ', '
    ) AS columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'retail_sales'
GROUP BY TABLE_NAME
ORDER BY TABLE_NAME;

SELECT
  SUM(total_amount) AS
  total_sales_revenue
  FROM orders;
  
  SELECT
     COUNT(order_id) AS total_orders
     FROM orders;
     
     SELECT 
        p.product_name,
        SUM(oi.quantity) AS
        total_quantity_sold FROM products p
        JOIN order_items oi
        ON p.product_id=oi.product_id
        GROUP BY p.product_name
        ORDER BY total_quantity_sold DESC LIMIT 5;
        
        SELECT
    c.category_name,
    SUM(oi.quantity * oi.price) AS category_revenue
FROM categories c
JOIN products p
    ON c.category_id = p.category_id
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY c.category_name
ORDER BY category_revenue DESC;

SELECT 
    DATE_FORMAT(order_date,'%Y_%m') AS sales_month,
    SUM(total_amount) AS monthly_revenue FROM orders
    GROUP BY sales_month
    ORDER BY sales_month;
    
    SELECT
      c.customer_name,
      COUNT(O.order_id) AS total_orders,
      SUM(o.total_amount) AS total_spent FROM customers c
      JOIN orders o ON c.customer_id= o.customer_id
      GROUP BY c.customer_id,
      c.customer_name
      ORDER BY total_spent DESC;
      
      SELECT
    DATE_FORMAT(payment_date, '%Y-%m') AS payment_month,
    COUNT(payment_id) AS total_payments
FROM payments
GROUP BY payment_month
ORDER BY payment_month;
      
    USE retail_sales;
    
    DESCRIBE payments;
