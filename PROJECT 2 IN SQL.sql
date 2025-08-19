/*retrive all customer from specific city*/
USE amazon;
#TASK 3#
/*TO SEE THE SPECIFIC CITY*/
SELECT NAME,CITY FROM CUSTOMERS WHERE CITY ="PATELBERG";

 /*SEE THE FULL TABLE*/
 SELECT*FROM CUSTOMERS;
 SELECT*FROM PRODUCTS;
 
 #TASK 3#
 /* TO SEE FRUIT NAME FROM PRODUCTS*/
 SELECT PRODUCTNAME FROM PRODUCTS WHERE CATEGORY="FRUITS";
 
 #TASK 4#
/*USE CUSTOMER ID AS A PRIMARY KEY */
USE AMAZON;
SELECT * FROM CUSTOMERS;
ALTER TABLE CUSTOMERS MODIFY CUSTOMERID VARCHAR(100) PRIMARY KEY;
 
 #TASK 4#
 /*AGE CANNONT BE NULL  AND MUST BE GREATER THAN 18*/
 
 ALTER TABLE CUSTOMERS modify age int not null check (age >18);
 
 /*ADD A UNIQUE CONSTRAINTS FOR NAME*/
 ALTER TABLE CUSTOMERS MODIFY NAME VARCHAR(30) UNIQUE;
 
 #ADDING NEW ROWS#
 #TASK 5#
 
 USE AMAZON
INSERT INTO PRODUCTS VALUES ("1D","WRITTINGTABLE","FURNITURE","TABLE",1550,5,"12ABCD"); 
 INSERT INTO PRODUCTS VALUE ("2D","PEN","STATIONARY","WRITTING",5,100,"1234ABC"
 SELECT* FROM PRODUCTS;
 
 #TASK 6 #
 /*UPDATE THE STOCK QUANTITY*/
 
 SELECT * FROM PRODUCTS;
UPDATE PRODUCTS SET STOCKQUANTITY = 500 WHERE PRODUCTID ="e4c3f640-fa46-4510-8f45-32df79fcaec4";

#TASK 7#
#DELETE SPECIFIC SUPPLIER#

USE AMAZON;
DELETE FROM SUPPLIERS WHERE CITY="NORTH AMBER";
SELECT * FROM SUPPLIERS;
SET SQL_SAFE_UPDATES=0;

#TASK 8#
/* TO CHECK THE REVIEW*/

SELECT * FROM REVIEWS;
ALTER TABLE REVIEWS
ADD CHECK( RATING BETWEEN 1 AND 5);

#TASK 8-2#
#ADDING CONSTRAIN DEFAULT#

ALTER TABLE CUSTOMERS
MODIFY PRIMEMEMBER varchar(50)DEFAULT "NO";

#TASK 9 -A #
/*CHECK THE ORDER DATE*/

SELECT * FROM ORDERS
WHERE ORDERDATE ="2024-01-01";

#TASK 9 -B# 
#DISPLAY THE LIST OF PRODUCTS HAVING RATINGS >5#

SELECT AVG(RATING),PRODUCTID FROM REVIEWS GROUP BY PRODUCTID HAVING AVG(RATING)>4;

#TASK 9 -C#
# total sales by product name#

use amazon;
select a.productname, sum(b.unitprice) as total_sales  
from products as a
join order_details as b
on( a.productid=b.productid)
group by a.productname 
order by total_sales desc;

#task 10#
/*FINDING TOTAL SPENDING*/
select customers.name ,sum(orders.orderamount)as total_spending
from customers
join orders on(customers.customerid = orders.customerid)
 group by customers.name
order by total_spending;

#task 10_b#
/*RANKING   THE  CUSTOMER*/

select distinct customers.name ,sum(orders.orderamount)as total_spending,
rank() over (order by sum( orders.orderamount)desc)as ranking
from customers
join orders on(customers.customerid = orders.customerid)
 group by customers.name;
/*order by total_spending*/

#task 10_C#
use amazon;
select customers.name ,sum(orders.orderamount)as total_spending
from customers
join orders on(customers.customerid = orders.customerid)
where orders.orderamount >5000
 group by customers.name
order by total_spending;

#task 11# -a
/*join the order and orderdetail table tocalculate total revenue per order*/
select*from orders;
select*from order_details;
select o.customerid,od.order_id,sum(o
.orderamount)as total_revenue
from orders as o
join order_details as od
on(o.order_id=od.order_id)
group by o.customerid,od.order_id
order by total_revenue desc;

#task 11_b#
/*identify customer who placed the most orders in a specific time periods*/
use amazon;
select*from customers;
select*from orders;
select c.customerid,c.name,count(o
.orderid)as total_orders
from customers as c
join order_details as o
on(c.customerid=o.customerid)
group by c.customerid,c.name
order by total_orders desc
limit 1;

#task 11_c#
/*find the supplier with the most products in stock*/
select*from products;
select*from suppliers;
select s.supplierid,s.suppliername,sum(p
.stockquantity) over()as stock
from products as p
join suppliers as s
on p.supplierid=s.supplierid
group by s.supplierid,s.suppliername
order by stock desc
limit 1;


/* TASK13 */
#Identify the top 3 products based on sales revenue? #
USE AMAZON;
SELECT*FROM PRODUCTS;
SELECT*FROM ORDER_DETAILS;
SELECT PRODUCTS.PRODUCTNAME, SUM(ORDER_DETAILS.QUANTITY*ORDER_DETAILS.UNITPRICE) AS REVENUE
FROM PRODUCTS 
JOIN ORDER_DETAILS 
ON (PRODUCTS.PRODUCTID=ORDER_DETAILS.PRODUCTID)
GROUP BY PRODUCTS.PRODUCTNAME
ORDER BY REVENUE DESC
LIMIT 3;

#TASK 13-B#
/* Find customers who haven’t placed any orders yet? */

SELECT*FROM CUSTOMERS;
SELECT*FROM ORDERS;
SELECT NAME AS NON_ORDERED_CUSTOMER
FROM CUSTOMERS AS C
LEFT JOIN ORDERS AS O
ON (C.CUSTOMER_ID=O.CUSTOMERID)
WHERE O.ORDER_ID IS NULL 
GROUP BY NAME;

/* TASK14 Which cities have the highest concentration of Prime members? */

SELECT CITY, COUNT(*) AS PRIME_MEMBERS
FROM CUSTOMERS
WHERE PRIMEMEMBER="YES"
GROUP BY CITY
ORDER BY PRIME_MEMBERS DESC ;

#TASK 14 _B#
/* What are the top 3 most frequently ordered categories? */

SELECT*FROM PRODUCTS;
SELECT*FROM ORDER_DETAILS;
SELECT CATEGORY, COUNT(O.ORDER_ID) AS MOST_ORDER_BY_CATEGORY
FROM PRODUCTS AS P
JOIN ORDER_DETAILS AS O
ON (P.PRODUCT_ID=O.PRODUCTID)
GROUP BY CATEGORY
ORDER BY MOST_ORDER_BY_CATEGORY DESC ;






 
 
 
 
 