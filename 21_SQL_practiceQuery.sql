--Find products with a price above 200
--Expected o/p : product_id, productname, modelname and productprice are in the exact same sequence.
--               The o/p should be sorted by productprice in descending order.
SELECT
    product_id, productname, modelname, productprice
    FROM products
    where productprice > 200
    ORDER BY 4 DESC; 