-- SELECT * FROM northwind.Products; is the name of the table that hold the products

-- 1
select  productid,productname,unitprice
from northwind.Products;

-- 2 Write a query to list the product id, product name, and unit price of every
-- product. Except this time, order then in ascending order by price.

select  productid,productname,unitprice 
from northwind.Products
order by unitprice asc;

-- 3 What are the products that we carry where the unit price is $7.50 or less?

select  productid,productname,unitprice 
from northwind.Products
where (unitprice <=7.50);  

-- 5. What are the products that we carry where we have at least 100 units on
-- hand? Order them in descending order by price.
select *from northwind.products
where (unitsinstock >=100 )
order by unitprice desc;

-- 6. What are the products that we carry where we have at least 100 units on
-- hand? Order them in descending order by price. If two or more have the
-- same price, list those in ascending order by product name.

select *from northwind.products
where (unitsinstock >=100 )
order by unitprice desc;

-- 7. What are the products that we carry where we have no units on hand, but 1
-- or more units of them on backorder? Order them by product name.

select * from northwind.products
where (unitsinstock >= 100)
order by unitprice desc, productname asc;

-- 8. What is the name of the table that holds the types (categories) of the items
-- Northwind sells?
 -- catagories

-- 9. Write a query that lists all of the columns and all the rows of the categories
-- table? What is the category id of seafood?
select * from northwind.Categories;
-- seafood id is 8


-- 10. Examine the Products table. How does it identify the type (category) of
-- each item sold? Write a query to list all of the seafood items we carry.
-- it identifies by using a number to group things
select categoryid,productname
from northwind.products 
where categoryid=8;



-- 11. What are the first and last names of all of the Northwind employees?
select firstname,lastname
from northwind.Employees;

-- 12. What employees have "manager" in their titles?
select firstname,lastname, title
from northwind.Employees
where title like '%manager%';

-- 13. List the distinct job titles in employees.
select distinct title
from northwind.Employees;

-- 14. What employees have a salary that is between $200 0 and $2500?
select firstname,lastname,salary,Title
from northwind.Employees
where salary between 200 and 2500;


-- 15. List all the information about all of Northwind's suppliers.
select * from northwind.suppliers;

-- 16. Examine the Products table. How do you know what supplier supplies
-- each product? Write a query to list all the items that "Tokyo Traders"
-- supplies to Northwind
select productname
from northwind.products
where supplierid = 4;

--mySql
manager