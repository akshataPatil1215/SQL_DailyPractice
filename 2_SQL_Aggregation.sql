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


/* 5.Calculate the average age of customers in each city
Expected o/p : city and avg_age are in the exact same sequence.
              The o/p should be sorted by city in descending order. */

SELECT
city, AVG(age) AS avg_age
FROM customers
GROUP BY 1
ORDER BY 1 ASC;


/* 6.Determine the number of restuarants in each price range that allow smoking.
Expected o/p : price, count the number of restuarants as num_restuarants are in the exact same sequence.*/

SELECT
price, count(restuarant_id) AS num_restuarants
FROM restuarants
WHERE smoking_allowed = 'Yes'
GROUP BY 1;


/* 7.Find the total number of restuarants for each cuisine.
Expected o/p : cuisine_id, the total number of restuarants are in the exact same sequence.
                The o/p should be sorted by cuisine_id in ascending order.*/

SELECT
cuisine_id, COUNT(restuarant_id) AS total_number_restuarants
FROM restaurant_cuisines
GROUP BY 1
ORDER BY 1 ASC;


/* 8.How many restuarants are there in total across cities?
Expected o/p : city and number of restuarants as num_restuarants are in the exact same sequence.
                The o/p should be sorted by city in ascending order.*/

SELECT
city, COUNT(restaurant_id) AS total_number_restaurants
FROM restaurants
GROUP BY 1
ORDER BY 1 ASC;


/* 9.Count the number of restuarants in each price range in Ciudad Victoria city
Expected o/p : city, price and restuarant_count are in the exact same sequence.*/

SELECT
city, price, COUNT(restaurant_id) AS restaurants_count
FROM restaurants
WHERE city = 'Ciudad Victoria'
GROUP BY 1, 2;

/* 10.What is the count of franchise restuarants in each city?
Expected o/p : city and count of restuarants are in the exact same sequence.
                The o/p should be sorted by city in ascending order.*/

SELECT
city, COUNT(restaurant_id) AS franchise_restaurants
FROM restaurants
WHERE franchise = 'Yes' 
GROUP BY 1
ORDER BY 1 ASC;


/* 11.Calculate the count of cusstomers in each city where the customers count exceeds 5
Expected o/p : city and customer_count are in the exact same sequence.
                The o/p should be sorted by city in ascending order.*/

SELECT
city, COUNT(customer_id) AS customer_count
FROM customers
GROUP BY 1
HAVING COUNT(customer_id) > 5
ORDER BY 1 ASC;


/* 12.Find the count of customer IDsand the total number of orders placed by each customers, but only include
      count those customers who have placed atleast 2 orders.
Expected o/p : customer_id and total_orders are in the exact same sequence.
                The o/p should be sorted by customer_id in ascending order.*/

SELECT
customer_id, COUNT(order_id) AS total_orders
FROM orders
GROUP BY 1
HAVING COUNT(order_id) >= 2
ORDER BY 1 ASC;


/* 13.Retrive the order Ids and the total list for each orders. Only include orders with a total list price exceeding $10,000.
Expected o/p : order_id and total_list_price are in the exact same sequence.
                The o/p should be sorted by total_list_price in ascending order.*/

SELECT
order_id, sum(list_price) AS total_list_price
FROM order_items
GROUP BY 1
HAVING sum(list_price) > 10000
ORDER BY 2 ASC;


/* 14.Find the Total sales amount (quantity * list_price) per product for products with sales amount greater than $1000.
Expected o/p : product_id and total_sales in the exact same sequence.
                The o/p should be sorted by total_sales in ascending order.*/

SELECT
product_id, sum(quantity * list_price) AS total_sales
FROM order_items
GROUP BY 1
HAVING sum(quantity * list_price) > 1000
ORDER BY 2 ASC;


/* 15.Find the number of products in each brand.
Expected o/p : brand_id and num_products are in the exact same sequence.
                The o/p should be sorted by num_products in ascending order.*/

SELECT
brand_id, COUNT(brand_id) AS num_products
FROM products
GROUP BY 1
ORDER BY 2 ASC;


/* 16.Find the number of orders handled by each staff member.
Expected o/p : staff_id and order_count are in the exact same sequence.
                The o/p should be sorted by order_count in ascending order.*/

SELECT
staff_id, COUNT(order_id) AS order_count
FROM orders
GROUP BY 1
ORDER BY 2 DESC;


/* 17.Determine the total of each product sold.
Expected o/p : product_id and total_quantity are in the exact same sequence.
                The o/p should be sorted by total_quantity in ascending order.*/

SELECT
product_id, SUM(quantity) AS total_quantity
FROM order_items
GROUP BY 1
ORDER BY 2 DESC;


/* 18.Find the average list price of products in each category 
Expected o/p : category_id and avg_list_price are in the exact same sequence.
                The o/p should be sorted by category_id in ascending order.*/

SELECT
category_id, AVG(list_price) AS avg_list_price
FROM products
GROUP BY 1
ORDER BY 1 ASC;


/* 19.Find the average food rating for restaurant with a minimum overall rating of 4. 
Expected o/p : Average of food_rating*/

SELECT
AVG(food_rating) as as_food_rating
FROM ratings
WHERE overall_rating >= 4;


/* 20.Count the number of customers who are smokers and are older than 20. 
Expected o/p : Count the consumer_id*/

SELECT
COUNT(consumer_id) as total_customers
FROM customers
WHERE smoker = 'Yes' and age > 20;


/* 21.Calculate the average age of customers in each city.
Expected o/p : city and avg_age are in the exact same sequence.
                The o/p should be sorted by city in ascending order.*/

SELECT
city, avg(age) AS avg_age
FROM customers
GROUP BY 1
ORDER BY 1 ASC;


/* 22.Determine the number of restaurants in each price range that allow smoking.
Expected o/p : price, count the number of restaurants as num_restaurants.*/

SELECT
price, COUNT(restaurant_id) AS num_restaurants
FROM restaurants
WHERE smoking_allowed = 'Yes'
GROUP BY 1;


/* 23.Find the total numebr restaurants for each cuisine.
Expected o/p : cuisine_id, the total number of restaurants are in the exact same sequence.
                The o/p should be sorted by cuisine_id in ascending order.*/

SELECT
cuisine_id, COUNT(restaurant_id) AS total_restaurants
FROM restaurants_cuisines
GROUP BY 1
ORDER BY 1 ASC;


/* 24.How many restaurants are there in total across all cities.
Expected o/p : city and number of restaurants as  num_restaurants are in the exact same sequence.
                The o/p should be sorted by city in ascending order.*/

SELECT
city, COUNT(restaurant_id) AS num_restaurants
FROM restaurants
GROUP BY 1
ORDER BY 1 ASC;


/* 25.Count the number of restaurants in each price range in Ciudad Victoria city.
Expected o/p : city, price and restaurant_count are in the exact same sequence.*/

SELECT
city, price, COUNT(restaurant_id) AS restaurant_count
FROM restaurants
WHERE city = 'Ciudad Victoria'
GROUP BY 1, 2;


/* 26.What is the count of franchise restaurants in each city?
Expected o/p : city and count of restaurants are in the exact same sequence.
                The o/p should be sorted by city in ascending order.*/

SELECT
city, COUNT(restaurant_id) AS restaurant_count  
FROM restaurants
WHERE franchise = 'Yes'
GROUP BY 1
ORDER BY 1 ASC;


/* 27.Find the total numebr customers who are smokers and have a medium budget.
Expected o/p : Count the number of customers.*/

SELECT
COUNT(consumer_id) AS customers_count
FROM customers
WHERE smoker = 'Yes' and budget = 'Medium';


/* 28.What is the average age of married customers?
Expected o/p : Avearage age of customers.*/

SELECT
avg(age) AS avg_age_customers
FROM customers
WHERE marital_status = 'Married';


/* 29.How amny customers who identify as casual drinkers reside in each city?
Expected o/p : The city and count of customers are in the exact same sequence.
                The o/p should be sorted by city in ascending order.*/

SELECT
city, COUNT(consumer_id) AS customer_count  
FROM customers
WHERE drink_level = 'Casual Drinker'
GROUP BY 1
ORDER BY 1 ASC;


/* 30. Which restaurant have an avaerage overall rating above 2?
Expected o/p : restaurant_id and average of overall rating as avg_overall_rating in the exact same sequence.
                The o/p should be sorted by avg_overall_rating in ascending order.*/

SELECT
restaurant_id, AVG(overall_rating) AS avg_overall_rating  
FROM ratings
GROUP BY 1 
HAVING AVG(overall_rating) > 2
ORDER BY 2 ASC;


/* 31.Determine the total number of restaurants whith a food rating equal to 5.
Expected o/p :Number of restaurants.*/

SELECT
COUNT(restaurant_id) AS total_restaurants
FROM ratings
WHERE food_rating = 5;


/* 32.Determine the total number of restaurants whith an overall rating between 3 and 4.
Expected o/p :Number of restaurants.*/

SELECT
COUNT(restaurant_id) AS total_restaurants
FROM ratings
WHERE overall_rating between 3 and 4;


/* 33.Count the total number of consumers who use Public transportaion.
Expected o/p : Count of consumer_id as public_transport_users.*/

SELECT
COUNT(consumer_id) AS public_transport_user
FROM customers
WHERE transportaion_method between 3 and 4;


/* 34. Find the restaurant with the lowest average food rating.
Expected o/p : restaurant_id and average of food rating as avg_food_rating in the exact same sequence.*/

SELECT
restaurant_id, AVG(food_rating) AS avg_food_rating  
FROM ratings
GROUP BY 1 
ORDER BY 2 ASC
LIMIT 1;


/* 35.What is the total number of customers from each state.
Expected o/p : state and total number of customers as total_cutsomtomers are in the exact same sequence.*/

SELECT
state, COUNT(consumer_id) AS total_customers
FROM customers
GROUP BY 1;
