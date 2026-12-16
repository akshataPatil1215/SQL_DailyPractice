/*1.Find the maximum quantity of each product sold.
Expected o/p : product_id and Max_quantity are in the exact same sequence.
               The o/p should be sorted by product_id in ascending order.*/
SELECT
    product_id, MAX(quantity) AS Max_quantity
    FROM order_items
    GROUP BY product_id
    ORDER BY 1 ASC;


/* 2.Find the total number of customers in each city, where the city status with 'N'
Expected o/p : The city and totalcustomers are in the exact same sequence.
              The o/p should be sorted by total_customers in ascending order. */
SELECT
    city, COUNT(customer_id) AS total_customers
    from customers
    WHERE city LIKE 'N%'
    GROUP BY 1
    ORDER BY 2 ASC;


/* 3.Find the most popular product by the total quantity sold.
Expected o/p : Product_id and total_quantity are in the exact same sequence.
              The o/p should be sorted by total_quantity in descending order. */
SELECT
    product_id, SUM(quantity) AS total_quantity
    FROM order_items
    GROUP BY by 1
    ORDER BY 2
    LIMIT 1;


/* 4.Find the maximum and minimum list prices for products for each category
Expected o/p : category_id, max_price and min_price are in the exact same sequence.
              The o/p should be sorted by category_id in descending order. */
SELECT
    category_id, MAX(list_price) AS max_price, MIN(list_price) AS min_price
    FROM products
    GROUP BY 1
    ORDER BY 1 ASC;