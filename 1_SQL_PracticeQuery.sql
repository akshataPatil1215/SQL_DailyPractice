-- Select the product names and their corresponding prices from the PRODUCTS table where the price is less than 50.
--●	Expected Output: Product names and prices where the price is less than 50 in the exact same sequence, sorted by product name in ascending order.

SELECT productname, productprice
FROM products
WHERE productprice < 50
ORDER BY productname ASC;


--Find the names and email addresses of customers born after 1979.
--•	Expected Output: The first name, last name, and email address in the exact same sequence, sorted by first name and last name in ascending order.

SELECT firstname, lastname, emailaddress
FROM customers
WHERE birthdate > '1979-12-31'
ORDER BY firstname ASC, lastname ASC;
