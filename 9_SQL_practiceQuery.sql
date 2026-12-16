--List all products with a price greater than 500:
--Expected output: Productname and productprice are in the exact same sequence.
--                 The output should be sorted by product price in descending order.
SELECT
  productname,
  productprice
FROM products
WHERE productprice > 500
ORDER BY productprice DESC;
