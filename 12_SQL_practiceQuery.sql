--Find all the products with 'Blue' color and price under 20
----Expected o/p : productname, productcolor and productprice are in the exact same sequence.
--               The o/p should be sorted by productprice  in descending order.
SELECT
    productname, productcolor, productprice
    FROM products
    WHERE productcolor = 'Blue' or productprice < 20
    ORDER BY 3 DESC;