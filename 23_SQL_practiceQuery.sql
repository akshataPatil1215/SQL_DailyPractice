--Find the first 5 products by the highest product price.
--Expectd o/p : product_id, productname and productprice are in the same exact sequence.
--              the o/p should be sorted by product price in descending order
SELECT
    product_id, productname, productprice
    FROM products
    ORDER BY 3 DESC
    LIMIT 5;