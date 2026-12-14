-- Select the product names and their corresponding prices from the PRODUCTS table where the price is less than 50.
--●	Expected Output: Product names and prices where the price is less than 50 in the exact same sequence, sorted by product name in ascending order.

SELECT productname, productprice
FROM products
WHERE productprice < 50
ORDER BY productname ASC;
