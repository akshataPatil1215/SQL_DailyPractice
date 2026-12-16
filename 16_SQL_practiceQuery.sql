--Find products with a price range between 300 and 500.
--Expected o/p : product_id, productname and priductprice are in the exact same sequence.
--               The o/p should be sorted by returndate and territory_id in ascending order.
SELECT
    product_id, productname, priductprice
    FROM products
    WHERE priductprice = 300 AND 500
    ORDER BY 1 ASC;