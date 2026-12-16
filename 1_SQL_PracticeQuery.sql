/*  1.Select the product names and their corresponding prices from the PRODUCTS table where the price is less than 50.
    Expected Output: Product names and prices where the price is less than 50 in the exact same sequence, sorted by product
                     name in ascending order. */

SELECT productname, productprice
FROM products
WHERE productprice < 50
ORDER BY productname ASC;

/*  2.Find the names and email addresses of customers born after 1979.
      Expected Output: The first name, last name, and email address in the exact same sequence, 
                       sorted by first name and last name in ascending order.*/

SELECT firstname, lastname, emailaddress
FROM customers
WHERE birthdate > '1979-12-31'
ORDER BY firstname ASC, lastname ASC;

/*  3.Find the numver of distinct product models availabel.
      Expected o/p: distinct_models */

SELECT COUNT(DISTINCT modelname) as distinct_modelname
FROM products

/*  4.Select the unique territories from the TERRITORY table.
      Expected output: Unique territories with their respective region, country, and continent
                       are in the exact same sequence. The output should be sorted by region and country in ascending order.*/

SELECT DISTINCT salesterritory_id, region, country, continent
FROM territory
ORDER BY region ASC, country ASC;

/* 5.Count of total products returned 
     Expected o/p: Total-returns */

SELECT
COUNT(product_id) as total_returns
FROM returns;

/*  6.Count of customers in each eductionlevel.
      Expected o/p : eductionlevel and customer_count are in the exact same sequence.
                     o/p should be sorted in ascending order. */
SELECT 
eductionlevel, COUNT(eductionlevel) as customer_count
FROM customers
GROUP BY 1
ORDER BY 1;

--Find the total numbers of unique products retirned across all territories
--Expeceted o/p : unique_products_retuned
SELECT
    COUNT(DISTINCT product_id) as unique_products_returned
    FROM returns;

--Find the numer of distinct customers categoriesed by gender
--Expected o/p: gender and customer_by_gender are in the exact same sequence.
--              The o/p should be sorted by customers_by_gender in Descending order.
SELECT 
    genderr, COUNT(DISTINCT customer_id) as customers_by_gender
    FROM customers
    GROUP BY 1
    ORDER BY 2 DESC;

--List all products with a price greater than 500:
--Expected output: Productname and productprice are in the exact same sequence.
--                 The output should be sorted by product price in descending order.
SELECT
  productname,
  productprice
FROM products
WHERE productprice > 500
ORDER BY productprice DESC;
















