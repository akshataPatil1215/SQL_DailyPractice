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

/*  7.Find the total numbers of unique products retirned across all territories
Expeceted o/p : unique_products_retuned*/

SELECT
COUNT(DISTINCT product_id) as unique_products_returned
FROM returns;

/*  8.Find the numer of distinct customers categoriesed by gender
      Expected o/p: gender and customer_by_gender are in the exact same sequence.
                    The o/p should be sorted by customers_by_gender in Descending order.*/

SELECT 
    genderr, COUNT(DISTINCT customer_id) as customers_by_gender
    FROM customers
    GROUP BY 1
    ORDER BY 2 DESC;

/*  9.List all products with a price greater than 500:
      Expected output: Productname and productprice are in the exact same sequence.
                       The output should be sorted by product price in descending order.*/

SELECT
  productname,
  productprice
FROM products
WHERE productprice > 500
ORDER BY productprice DESC;

/*  10.Identity all orders placed after '2020-02-01'
       Expected o/p: ordernumber, order date are in the same sequence.
                     The o/p should be sorted by order date and ordernumber by ascending order*/

SELECT
    ordernumber, orderdate
    FROM sales
    WHERE orderdate > '2020-02-01'
    ORDER BY 1 ASC, 2 ASC;

/*  11.Find all customers with an anual income greater than 75000 and no children
       Expected o/p : firstname, lastname, annualincome are in the exact same sequence.
                      The o/p should be sorted by annualincome in descending order. */
SELECT
    firstname, lastname, annulaincome
    FROM customers
    WHERE annualincome > 75000 AND totalchildren = 0 
    ORDER BY 3 DESC;

/*  12.Find all the products with 'Blue' color and price under 20
       Expected o/p : productname, productcolor and productprice are in the exact same sequence.
                      The o/p should be sorted by productprice  in descending order.*/
SELECT
    productname, productcolor, productprice
    FROM products
    WHERE productcolor = 'Blue' or productprice < 20
    ORDER BY 3 DESC;

/*  13.Find the customer with maritial status 'M' and with total children greater than 2.
       Expected o/p : firstname, lastname and totalchildren are in the exact same sequence.
                      The o/p should be sorted by firstname and last name in ascending order.*/
SELECT
    firstname, lastname, totalchildren
    FROM customers
    WHERE maritalstatus = 'M' AND totalchildren > 2
    ORDER BY 1 ASC, 2 ASC;

/*  14.Find the customers with last name 'JOHNSON' and who all are homeowner 'Y'
       Expected o/p : customer_id, firstname, lastname and homeowner are in the exact same sequence.
                      The o/p should be sorted by customer_id in ascending order.*/
SELECT
    customer_id, firstname, lastname, homeowner
    FROM customers
    WHERE lastname = 'JOHNSON' AND homeowner = 'Y'
    ORDER BY 1 ASC;

/*  15.Find all returns between the range 2020-04-01  and 2020-06-04.
       Expected o/p : returndate, territory_id, product_id and returnquantity are in the exact same sequence.
                      The o/p should be sorted by returndate and territory_id in ascending order.*/
SELECT
    returndate, territory_id, product_id, returnquantity
    FROM returns
    WHERE returndate = '2020-04-01' AND '2020-06-04'
    ORDER BY 1 ASC, 4 ASC;

/*  16.Find products with a price range between 300 and 500.
       Expected o/p : product_id, productname and priductprice are in the exact same sequence.
                      The o/p should be sorted by returndate and territory_id in ascending order.*/
SELECT
    product_id, productname, priductprice
    FROM products
    WHERE priductprice = 300 AND 500
    ORDER BY 1 ASC;

/*  17.Find products with red coours or sizes M
       Expected o/p : product_id, productname, productcolor and productsize are in the exact same sequence.
                      The o/p should be sorted by returndate and territory_id in ascending order.*/
SELECT
    product_id, productname, productcolor, productsize
    FROM products
    WHERE productcolor = 'Red' AND productsize = 'M'
    ORDER BY 2 ASC;

/*  18.Retrive all customers who have occupation 'Professional', 'Skilled Manual' and 'Clerical'
       Expected o/p : customer_id, firstname, lastname and occupation are in the exact same sequence.
                      The o/p should be sorted by firstname and lastname in ascending order.*/
SELECT
    customer_id, firstname, lastname, occupation
    FROM products
    WHERE occupation in ('Professional', 'Skilled Manual','Clerical')
    ORDER BY 2 ASC, 3 ASC;

/*  19.List all subcategories whre the name ends with 'kes'
       Expected o/p : subcategoryname
                      The o/p should be sorted in ascending order.*/
SELECT
    subcategoryname
    FROM subcategories
    WHERE subcategoryname LIKE (%kes)
    ORDER BY 1 ASC; 

/*  20.Find all the list of customers in order of thier annual income.
       Expected o/p : customer_id, annualincome, firstname and lastname are in the exact same sequence.
                      The annualincome(highest to lowest), with a secondary sort by last name in ascending order.*/
SELECT
    customer_id, annualincome, firstname, lastname
    FROM customers
    ORDER BY 2 DESC, 3 ASC; 

/*  21.Find products with a price above 200
       Expected o/p : product_id, productname, modelname and productprice are in the exact same sequence.
                      The o/p should be sorted by productprice in descending order.*/
SELECT
    product_id, productname, modelname, productprice
    FROM products
    where productprice > 200
    ORDER BY 4 DESC; 

/*  22.Find firstname, lastname and gender of customers who are married and have more than 3 children
       Expected o/p : firstname, lastname and gender are in the exact same sequence.
                      The o/p should be sorted by firstname and lastname in ascending order.*/
SELECT
    firstname, lastname, gender
    FROM maritalstatus = 'M' and totalchildren > 3
    ORDER BY 1 ASC, 2 ASC; 

/*  23.Find the first 5 products by the highest product price.
       Expectd o/p : product_id, productname and productprice are in the same exact sequence.
                     the o/p should be sorted by product price in descending order*/
SELECT
    product_id, productname, productprice
    FROM products
    ORDER BY 3 DESC
    LIMIT 5;
