-- CREATE schema assignment
CREATE SCHEMA assignment;

set search_path to assignment;

show search_path;


-- CREATE Customers table in the assignment schema
CREATE TABLE assignment.customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    phone_number VARCHAR(50),
    registration_date DATE,
    membership_status VARCHAR(10)
);
-- CREATE Products table in the assignment schema
CREATE TABLE assignment.products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10, 2),
    supplier VARCHAR(100),
    stock_quantity INT
);
-- CREATE Sales table in the assignment schema
CREATE TABLE assignment.sales (
    sale_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity_sold INT,
    sale_date DATE,
    total_amount DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES assignment.customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES assignment.products(product_id)
);

-- CREATE Inventory table in the assignment schema
CREATE TABLE assignment.inventory (
    product_id INT PRIMARY KEY,
    stock_quantity INT,
    FOREIGN KEY (product_id) REFERENCES assignment.products(product_id)
);

-- Inserting data into assignment.Customers table
INSERT INTO assignment.Customers 
(customer_id, first_name, last_name, email, phone_number, registration_date, membership_status) 
VALUES
(1, 'Karen', 'Molina', 'gonzalezkimberly@glass.com', '(728)697-1206', '2020-08-27', 'Bronze'),
(2, 'Elizabeth', 'Archer', 'tramirez@gmail.com', '778.104.6553', '2023-08-28', 'Silver'),
(3, 'Roberta', 'Massey', 'davislori@gmail.com', '+1-365-606-7458x399', '2024-06-12', 'Bronze'),
(4, 'Jacob', 'Adams', 'andrew72@hotmail.com', '246-459-1425x462', '2023-02-10', 'Gold'),
(5, 'Cynthia', 'Lowery', 'suarezkiara@ramsey.com', '001-279-688-8177x4015', '2020-11-13', 'Silver'),
(6, 'Emily', 'King', 'igoodwin@howard.com', '(931)575-5422x5900', '2021-05-01', 'Silver'),
(7, 'Linda', 'Larsen', 'pware@yahoo.com', '289-050-2028x7673', '2021-08-20', 'Silver'),
(8, 'Angela', 'Hanson', 'zanderson@gmail.com', '+1-403-917-3585', '2023-03-17', 'Bronze'),
(9, 'Whitney', 'Wilson', 'norma70@yahoo.com', '001-594-317-6656', '2024-01-27', 'Bronze'),
(10, 'Angela', 'Atkins', 'burnsjorge@medina.org', '344.217.5788', '2025-02-05', 'Silver'),
(11, 'Gary', 'Lucero', 'ssnyder@hotmail.com', '001-842-595-7853', '2024-10-08', 'Silver'),
(12, 'Matthew', 'Romero', 'jennifer22@gmail.com', '556.328.91896', '2022-04-07', 'Bronze'),
(13, 'Ronald', 'Thompson', 'hramos@hayes.biz', '298-487-2483', '2023-07-31', 'Bronze'),
(14, 'Suzanne', 'Anderson', 'michaelcole@ruiz-ware.com', '+1-018-029-7257', '2023-11-02', 'Bronze'),
(15, 'Mary', 'Kelly', 'matthewmurphy@gmail.com', '(845)934-9x286', '2021-01-20', 'Bronze'),
(16, 'John', 'George', 'burnettlauren@gmail.com', '+1-708-200-4286', '2022-05-17', 'Bronze'),
(17, 'James', 'Rodriguez', 'brownbrian@blair-sanford.com', '8826047658', '2022-11-25', 'Gold'),
(18, 'Steven', 'Burnett', 'zblackburn@yahoo.com', '(055)912-6726x1246', '2020-01-28', 'Gold'),
(19, 'Jonathan', 'White', 'millsseth@choi-kelly.org', '755-979-1934x772', '2022-02-06', 'Bronze'),
(20, 'Christopher', 'Santiago', 'heidimaddox@hotmail.com', '118-589-6973x058', '2021-10-16', 'Silver'),
(21, 'John', 'Diaz', 'gsmith@hotmail.com', '369.915.4337', '2022-09-17', 'Gold'),
(22, 'Curtis', 'Rose', 'ryanmartinez@moore.com', '(921)461-2128', '2021-12-14', 'Bronze'),
(23, 'Charles', 'Hughes', 'jonesangela@frank-lynn.com', '(152)603-5387x8994', '2024-07-29', 'Silver'),
(24, 'Sarah', 'Cooke', 'whitedennis@tucker.org', '(641)830-6756x56741', '2024-12-15', 'Bronze'),
(25, 'Luis', 'Harrison', 'melvin70@gmail.com', '516.509.9493', '2021-08-19', 'Silver'),
(26, 'Annette', 'Greene', 'aaron68@hall.com', '(733)734-1847x1078', '2025-04-12', 'Bronze'),
(27, 'Melissa', 'Jacobson', 'becklarry@gmail.com', '562-245-7784x4729', '2023-04-28', 'Bronze'),
(28, 'Julie', 'Gardner', 'adamsrodney@hall.com', '+1-014-029-3206x188', '2024-03-31', 'Gold'),
(29, 'Margaret', 'Taylor', 'lfuller@hotmail.com', '(299)340-8900x297', '2021-09-06', 'Bronze'),
(30, 'Erika', 'Mckee', 'wsmith@gmail.com', '(160)040-7321', '2021-05-25', 'Silver'),
(31, 'Donna', 'Whitney', 'justinnicholson@gmail.com', '7086491657', '2022-08-07', 'Gold'),
(32, 'Kristina', 'Wade', 'ashley30@richards-young.com', '603-604-2831x303', '2024-03-16', 'Silver'),
(33, 'Joshua', 'Green', 'ihartman@yahoo.com', '988-232-8285x00933', '2024-05-14', 'Silver'),
(34, 'John', 'Leblanc', 'herickson@green.info', '229.016.2527x20209', '2022-12-24', 'Silver'),
(35, 'Nicholas', 'Campbell', 'ghernandez@hotmail.com', '(982)215-6626', '2022-06-06', 'Gold'),
(36, 'Christopher', 'Hicks', 'ryan48@gmail.com', '884.881.7758', '2021-04-03', 'Silver'),
(37, 'Craig', 'Miller', 'scampbell@johnson.net', '390-328-7286x021', '2024-04-30', 'Silver'),
(38, 'Jennifer', 'Bailey', 'dwright@hotmail.com', '001-992-011-9250', '2022-09-07', 'Silver'),
(39, 'Emma', 'Davis', 'lisalester@hotmail.com', '911.706.3025', '2021-06-04', 'Gold'),
(40, 'Michael', 'Wilson', 'lmerritt@wallace-wang.com', '462.021.3233', '2025-01-14', 'Bronze'),
(41, 'Sarah', 'Church', 'deniseramos@gmail.com', '(840)285-3653x61868', '2021-03-14', 'Silver'),
(42, 'Carolyn', 'Stevenson', 'george62@garrison.net', '040.179.1155', '2024-07-26', 'Silver'),
(43, 'Sarah', 'Cole', 'amandamartin@hotmail.com', '481-651-5206x4800', '2024-07-27', 'Silver'),
(44, 'Jeremiah', 'Lozano', 'bethany38@lopez.net', '846-327-7426', '2023-01-02', 'Bronze'),
(45, 'Leslie', 'Boyd', 'cartermorgan@scott-franco.com', '+1-583-786-3525', '2022-10-22', 'Silver'),
(46, 'Carrie', 'Anderson', 'stevenlivingston@yahoo.com', '+1-086-709-5530x6149', '2024-08-23', 'Gold'),
(47, 'Jared', 'Davis', 'mooretodd@cook.com', '001-069-544-8807x2397', '2022-08-29', 'Bronze'),
(48, 'James', 'Soto', 'patriciaburns@yahoo.com', '129.857.8193x421', '2023-01-27', 'Gold'),
(49, 'Cody', 'Kline', 'bradfordleslie@hotmail.com', '+1-710-706-3703x7998', '2022-06-28', 'Bronze'),
(50, 'Jennifer', 'Perkins', 'austinowens@hill.info', '762.009.1882', '2020-10-19', 'Silver');

select * from assignment.customers;

-- Inserting data into assignment.Products table
INSERT INTO assignment.Products 
(product_id, product_name, category, price, supplier, stock_quantity) 
VALUES
(1, 'Laptop', 'Electronics', 999.99, 'Dell', 50),
(2, 'Smartphone', 'Electronics', 799.99, 'Samsung', 150),
(3, 'Washing Machine', 'Appliances', 499.99, 'LG', 30),
(4, 'Headphones', 'Accessories', 199.99, 'Sony', 100),
(5, 'Refrigerator', 'Appliances', 1200.00, 'Whirlpool', 40),
(6, 'Smart TV', 'Electronics', 1500.00, 'Samsung', 20),
(7, 'Microwave', 'Appliances', 180.00, 'Panasonic', 75),
(8, 'Blender', 'Appliances', 50.00, 'Ninja', 200),
(9, 'Gaming Console', 'Electronics', 350.00, 'Sony', 60),
(10, 'Wireless Mouse', 'Accessories', 25.00, 'Logitech', 300),
(11, 'Keyboard', 'Accessories', 49.99, 'Logitech', 250),
(12, 'Monitor', 'Electronics', 250.00, 'Acer', 120),
(13, 'External Hard Drive', 'Electronics', 80.00, 'Seagate', 90),
(14, 'Tablet', 'Electronics', 400.00, 'Apple', 70),
(15, 'Smartwatch', 'Electronics', 199.99, 'Apple', 120);

select * from assignment.products;

-- Inserting data into assignment.Sales table
INSERT INTO assignment.Sales 
(sale_id, customer_id, product_id, quantity_sold, sale_date, total_amount) 
VALUES
(1, 1, 1, 1, '2023-07-15', 999.99),
(2, 2, 2, 2, '2023-08-20', 1599.98),
(3, 3, 3, 1, '2023-09-10', 499.99),
(4, 4, 4, 3, '2023-07-25', 599.97),
(5, 5, 5, 1, '2023-06-18', 1200.00),
(6, 6, 6, 1, '2023-10-05', 1500.00),
(7, 7, 7, 1, '2023-08-01', 180.00),
(8, 8, 8, 2, '2023-09-02', 100.00),
(9, 9, 9, 1, '2023-10-10', 350.00),
(10, 10, 10, 3, '2023-11-12', 75.00),
(11, 11, 11, 2, '2023-12-01', 100.00),
(12, 12, 12, 1, '2023-12-07', 250.00),
(13, 13, 13, 1, '2024-01-15', 80.00),
(14, 14, 14, 1, '2024-02-05', 400.00),
(15, 15, 15, 1, '2024-01-05', 199.99);

-- Inserting data into assignment.Inventory table
INSERT INTO assignment.inventory 
(product_id, stock_quantity) 
VALUES
(1, 50),
(2, 150),
(3, 30),
(4, 100),
(5, 40),
(6, 20),
(7, 75),
(8, 200),
(9, 60),
(10, 300),
(11, 250),
(12, 120),
(13, 90),
(14, 70),
(15, 120);

-- Select all data from assignment.Customers table
SELECT * FROM assignment.Customers;

-- Select all data from assignment.Products table
SELECT * FROM assignment.Products;

-- Select all data from assignment.Sales table
SELECT * FROM assignment.Sales;

-- Select all data from assignment.Inventory table

SELECT * FROM assignment.Inventory;

--PART 1

-- 1. Write a query to select all data from the `Customers` table.
select * from customers;


-- 2. Write a query to select the total number of products from the `Products` table.

select count(*) as total_products from products;


-- 3. Write a query to select the product name and its price from the `Products` table where the price is greater than 500.
select product_name ,price 
from products
where price >500;


-- 4. Write a query to find the average price of all products from the `Products` table.
select product_name, AVG(PRICE)
from products
group by product_name;

-- 5. Write a query to find the total sales amount from the `Sales` table.
select sum(total_amount)
from sales;

-- 6. Write a query to select distinct membership statuses from the `Customers` table.
select DISTINCT(membership_status)
from customers;

-- 7. Write a query to concatenate first and last names of all customers and show the result as `full_name`.
select concat(first_name,' ',last_name)as full_name
from customers;

-- 8. Write a query to find all products in the `Products` table where the category is 'Electronics'.
select product_name,category
from products
group by product_name,category;


-- 9. Write a query to find the highest price from the `Products` table.
select max(price)
from products;

-- 10. Write a query to count the number of sales for each product from the `Sales` table.
select count(sale_id),product_id
from sales
group by sale_id;


-- 11. Write a query to find the total quantity sold for each product from the `Sales` table.
select sum(quantity_sold)as total_quantity_sold,product_id
from sales
group by product_id;

-- 12. Write a query to find the lowest price of products in the `Products` table.
select min(price)
from products;


-- 13. Write a query to find customers who have purchased products with a price greater than 1000.
select* from products;
select * from customers;
select* from sales;


-- 14. Write a query to join the `Sales` and `Products` tables on product_id, and select the product name and total sales amount.
select p.product_name,s.total_amount
from products p
inner join sales s 
on p.product_id =s.product_id; 

-- 15. Write a query to join the `Customers` and `Sales` tables and find the total amount spent by each customer.
select c.first_name,s.total_amount
from customers c
inner join sales s
on c.customer_id= s.customer_id;

-- 16. Write a query to join the `Customers`, `Sales`, and `Products` tables, and show each customer's first and last name, product name, and quantity sold.
select c.first_name,c.last_name,p.product_name, s.quantity_sold
from customers c
inner join sales s
on c.customer_id= s.customer_id 
join products p
on s.product_id =p.product_id;

-- 17. Write a query to perform a self-join on the `Customers` table and find all pairs of customers who have the same membership status.
select distinct m.membership_status as membership,c.first_name
from customers c
inner join customers m on c.customer_id= m.customer_id;
-- 18. Write a query to join the `Sales` and `Products` tables, and calculate the total number of sales for each product.
select p.product_name, count(s.sale_id) as total_number_sales
from products p 
join sales s
on p.product_id=s.product_id
group by p.product_name;

-- 19. Write a query to find the products in the `Products` table where the stock quantity is less than 10.

select product_name,stock_quantity 
from products
where stock_quantity < 10;

-- 20. Write a query to join the `Sales` table and the `Products` table, and find products with sales greater than 5.
select p.product_name,s.quantity_sold
from products p
inner join sales s
on s.product_id=p.product_id
where s.quantity_sold > 5;


-- 21. Write a query to select customers who have purchased products that are either in the 'Electronics' or 'Appliances' category.
select c.first_name,c.last_name,p.category
from customers c
inner join sales s
on c.customer_id=s.customer_id
join products p
on s.product_id=p.product_id
where p.category in ('Electronics','Appliances');

-- 22. Write a query to calculate the total sales amount per product and group the result by product name.
select p.product_name, sum(s.total_amount) as total_sales_amount
from products p
inner join sales s
on p.product_id=s.product_id
group by p.product_name;


-- 23. Write a query to join the `Sales` table with the `Customers` table and select customers who made a purchase in the year 2023.
SELECT c.first_name, c.last_name, s.sale_date
FROM customers c
JOIN sales s
  ON c.customer_id = s.customer_id
WHERE EXTRACT(YEAR FROM s.sale_date) = 2023;

-- 24. Write a query to find the customers with the highest total sales in 2023.

SELECT c.first_name,c.last_name, s.sale_date,SUM(s.total_amount) as total_sales
FROM customers c
JOIN sales s
  ON c.customer_id = s.customer_id
WHERE EXTRACT(YEAR FROM s.sale_date) = 2023
group by c.first_name,c.last_name, s.sale_date
order by total_sales desc
limit 1;

-- 25. Write a query to join the `Products` and `Sales` tables and select the most expensive product sold.
select * from products;
select * from sales;

select p.product_name, s.total_amount
from products p
join sales s
on p.product_id =s.product_id
order by s.total_amount desc
limit 1;


-- 26. Write a query to find the total number of customers who have purchased products worth more than 500.
select s.customer_id, p.price
from sales s
join products p
on s.product_id =p.product_id
where p.price > 500;

-- 27. Write a query to join the `Products`, `Sales`, and `Customers` tables and find the total number of sales made by customers who are in the 'Gold' membership tier.
select c.membership_status,sum(s.total_amount)
from customers c
join sales s
on c.customer_id = s.customer_id
join products p
on s.product_id = p.product_id
where c.membership_status = 'Gold'
group by c.membership_status;

-- 28. Write a query to join the `Products` and `Inventory` tables and find all products that have low stock (less than 10).
select p.product_name, I.stock_quantity
from products p
join inventory I
on p.product_id=I.product_id
where I.stock_quantity< 10;

-- 29. Write a query to find customers who have purchased more than 5 products and show the total quantity of products they have bought.
select c.customer_id,sum(s.quantity_sold)as total_quantity
from customers c
join sales s
on c.customer_id =s.customer_id
group by c.customer_id,s.quantity_sold
having  sum(s.quantity_sold)>5;

-- 30. Write a query to find the average quantity sold per product.
select product_id,AVG(quantity_sold) as average_quantity
from  sales
group by product_id;

-- 31. Write a query to find the number of sales made in the month of December 2023.
select count(*) number_of_sales
from sales 
where EXTRACT(MONTH FROM sale_date) = 12 AND EXTRACT(YEAR FROM sale_date) = 2023;


-- 32. Write a query to find the total amount spent by each customer in 2023 and list the customers in descending order.
select customer_id,sale_date,sum(total_amount) as total_amount_spent 
from sales 
where EXTRACT(YEAR FROM sale_date) = 2023
group by customer_id,sale_date
order by customer_id desc;

-- 33. Write a query to find all products that have been sold but have less than 5 units left in stock.
select p.product_name,p.stock_quantity,s.quantity_sold
from products p
join sales s 
on p.product_id =s.product_id
where p.stock_quantity< 5;

-- 34. Write a query to find the total sales for each product and order the result by the highest sales.
select p.product_name, sum(s.total_amount) as total_sales
from products p 
join sales s 
on p.product_id=s.product_id
group by p.product_name,s.total_amount
order by s.total_amount DESC;

-- 35. Write a query to find all customers who bought products within 7 days of their registration date.
select c.customer_id,c.first_name,c.last_name,c.registration_date,s.sale_id,
s.sale_date, s.sale_date - c.registration_date
from customers c
JOIN sales s
ON c.customer_id = s.customer_id
s.sale_date - c.registration_date <= 7 and
s.sale_date - c.registration_date >= 0
ORDER BY c.customer_id;

-- 36. Write a query to join the `Sales` table with the `Products` table and filter the results by products priced between 100 and 500.

select product_name,price 
from products
where price between 100 and 500;
-- 37. Write a query to find the most frequent customer who made purchases from the `Sales` table.
select customer_id,count(*)as purchase_count
from sales
group by customer_id
order by purchase_count DESC
limit 1;
-- 38. Write a query to find the total quantity of products sold per customer.
select customer_id,sum(quantity_sold) as total_quantity_sold
from sales 
group by quantity_sold,customer_id;

-- 39.Write a query to find the products with the highest stock and lowest stock, and display em together in a single result set.
select  product_name, stock_quantity
from products
WHERE stock_quantity = (SELECT MAX(stock_quantity) FROM Products)
UNION
SELECT  product_name, stock_quantity
FROM Products
WHERE stock_quantity = (SELECT MIN(stock_quantity) FROM Products);

-- 40. Write a query to find products whose names contain the word 'Phone' and their total sales.
select p.product_name,sum(s.total_amount) as total_sales
from products p
join sales s
on p.product_id=s.product_id
where p.product_name like '%phone%'
group by p.product_name;

-- 41. Write a query to perform an `INNER JOIN` between `Customers` and `Sales`, then display the total sales amount and the product names for customers in the 'Gold' membership status.
select c.customer_id, c.membership_status,p.product_name, SUM(s.total_amount) as total_sales
from customers c
inner join sales s
on c.customer_id=s.customer_id
inner join products p 
on p.product_id=s.product_id
where c.membership_status = 'Gold';
group by c.customer_id,p.product_name;

-- 42. Write a query to find the total sales of products by category.
select p.category,sum(s.total_amount) as total_sales
from products p 
join sales s
on p.product_id=s.product_id
group by p.category;

-- 43. Write a query to join the `Products` table with the `Sales` table, and calculate the total sales for each product, grouped by month and year.
select p.product_name, EXTRACT(month from s.sale_date) as month,EXTRACT(year from s.sale_date) as year,sum(s.total_amount) as total_sales
from products p 
join sales s 
on s.product_id=p.product_id 
group by p.product_name,month,year;


-- 44. Write a query to join the `Sales` and `Inventory` tables and find products that have been sold but still have stock remaining.
select p.product_name,s.quantity_sold,i.stock_quantity
from products p
join sales s
on p.product_id=s.product_id
join inventory i
on p.product_id=i.product_id
where i.stock_quantity> 0;


-- 45. Write a query to find the top 5 customers who have made the highest purchases.
select customer_id,total_amount
from sales 
order by total_amount desc
limit 5;

-- 46. Write a query to calculate the total number of unique products sold in 2023.
select count(distinct product_id) as unique_products_sold
from sales
where EXTRACT(year from sale_date)= 2023;

-- 47. Write a query to find the products that have not been sold in the last 6 months.
SELECT p.product_id,p.product_name,EXTRACT(month from s.sale_date) as MONTH
FROM Products p
LEFT JOIN Sales s
    ON p.product_id=s.product_id
    AND s.sale_date  >= DATEADD(EXTRACT(month from s.sale_date, -6, GETDATE())
WHERE s.product_id is null;

-- 48. Write a query to select the products with a price range between $200 and $800, and find the total quantity sold for each.
select product_name,sum(price) as total_price
from products
where price between 200 and 800
group by product_name;

-- 49. Write a query to find the customers who spent the most money in the year 2023.
select customer_id, SUM(total_amount) as amount_spent,sale_date
from sales 
where EXTRACT(year from sale_date)= 2023
group by customer_id,sale_date
order by amount_spent DESC
limit 1;

-- 50. Write a query to select the products that have been sold more than 100 times and have a price greater than 200.
select  count(product_id) as total_sold,product_name,price 
FROM products
group by product_id,product_name
Having count(product_id) > 100
  AND price > 200;

 =====================================================
-- PART 2
-- =====================================================
-- =====================================================
-- SUBQUERY QUESTIONS
-- =====================================================

-- 51. Which customers have spent more than the average spending of all customers?
select c.first_name,c.last_name,s.total_amount
from customers c
join sales s
on c.customer_id=s.customer_id
where s.total_amount > (select AVG(total_amount) as avg_spending
                        from sales);

-- 52. Which products are priced higher than the average price of all products?
select product_name,price 
from products
where price > (select AVG(price) as average_price
               from products);

-- 53. Which customers have never made a purchase?
select c.customer_id,c.first_name,c.last_name
from customers c
left join sales s 
    on c.customer_id = s.customer_id
where s.customer_id IS NULL
order by c.first_name,c.last_name;

-- 54. Which products have never been sold?
select p.product_id,p.product_name
from products p
left join sales s 
    on p.product_id = s.product_id
where s.product_id IS NULL
order by p.product_name;

-- 55. Which customer made the single most expensive purchase?
SELECT c.customer_id,c.first_name,c.last_name, s.total_amount AS purchase_amount
FROM customers c
JOIN sales s 
    ON c.customer_id = s.customer_id
WHERE s.total_amount = (
    SELECT MAX(total_amount) 
    FROM sales
)
ORDER BY c.customer_id;
-- 56. Which products have total sales greater than the average total sales across all products?
select p.product_name,sum(s.total_amount) as total_sales
from products p 
join sales s
on p.product_id=s.product_id
where s.total_amount > (select AVG(total_amount)
                        from sales)
 group by p,product_name;
-- 57. Which customers registered earlier than the average registration date?
select customer_id,first_name,last_name,registration_date
   
from customers
where registration_date < (
    select TO_TIMESTAMP(AVG(EXTRACT(EPOCH FROM registration_date)))::date
    from customers)
order by registration_date;


-- 58. Which products have a price higher than the average price within their own category?
SELECT  p.category, p.product_id, p.product_name, p.price
FROM products p
WHERE p.price > (
    SELECT AVG(p2.price)
    FROM products p2
    WHERE p2.category = p.category
)
ORDER BY p.category, p.price DESC;

-- 59. Which customers have spent more than the customer with ID = 10?
SELECT  c.customer_id, c.first_name,c.last_name, SUM(s.total_amount) AS total_spent
FROM customers c
JOIN sales s 
    ON c.customer_id = s.customer_id

where s.total_amount > (select total_amount
                         from sales
                         where customer_id =10)
    
    GROUP BY c.customer_id, c.first_name,c.last_name

ORDER BY total_spent DESC;

-- 60. Which products have total quantity sold greater than the overall average quantity sold?
select p.product_name, sum(s.quantity_sold) as total_quantity
from products p 
join sales s
on p.product_id =s.product_id
where s.quantity_sold >( select AVG(quantity_sold)
                          from sales)
group by p.product_name;




 COMMON TABLE EXPRESSIONS (CTEs)
-- =====================================================

-- 61. Create an intermediate result that calculates the total amount spent by each customer,
--     then determine which customers are the top 5 highest spenders.
WITH customer_totals AS (
    SELECT 
        c.customer_id,
        c.first_name,c.last_name,
        SUM(s.total_amount) AS total_spent
    FROM customers c
    JOIN sales s 
        ON c.customer_id = s.customer_id
    GROUP BY c.customer_id, c.first_name,c.last_name
)
SELECT 
    customer_id, first_name,last_name, total_spent
FROM customer_totals
ORDER BY total_spent DESC
LIMIT 5;

-- 62. Create an intermediate result that calculates total quantity sold per product,
--     then determine which products are the top 3 most sold.
WITH product_totals AS (
    SELECT 
        p.product_id,
        p.product_name,
        SUM(s.quantity_sold) AS total_sold
    FROM products p
    JOIN sales s 
        ON p.product_id = s.product_id
    GROUP BY p.product_id, p.product_name
)
SELECT 
    product_id,
    product_name,
    total_sold
FROM product_totals
ORDER BY total_sold DESC
LIMIT 3;

-- 63. Create an intermediate result showing total sales per product category,
--     then determine which category generates the highest revenue.
WITH category_totals AS (
    SELECT 
        p.category,
        SUM(s.total_amount) AS total_revenue
    FROM products p
    JOIN sales s 
        ON p.product_id = s.product_id
    GROUP BY p.category
)
SELECT 
    category,
    total_revenue
FROM category_totals
ORDER BY total_revenue DESC
LIMIT 1;

-- 64. Create an intermediate result that calculates the number of purchases per customer,
--     then identify customers who purchased more than twice.
WITH customer_purchases AS (
    SELECT 
        c.customer_id,
        c.first_name,
        c.last_name,
        COUNT(s.sale_id) AS purchase_count
    FROM customers c
    JOIN sales s 
        ON c.customer_id = s.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name
)
SELECT 
    customer_id,
    first_name, 
    last_name,
    purchase_count
FROM customer_purchases
WHERE purchase_count > 2
ORDER BY purchase_count DESC;

-- 65. Create an intermediate result that calculates the total quantity sold per product,
--     then determine which products sold more than the average quantity sold.
WITH product_totals AS (
    SELECT 
        p.product_id,
        p.product_name,
        SUM(s.quantity_sold) AS total_sold
    FROM products p
    JOIN sales s 
        ON p.product_id = s.product_id
    GROUP BY p.product_id, p.product_name
),
average_totals AS (
    SELECT AVG(total_sold) AS avg_sold
    FROM product_totals
)
SELECT 
    pt.product_id,
    pt.product_name,
    pt.total_sold
FROM product_totals pt, average_totals at
WHERE pt.total_sold > at.avg_sold
ORDER BY pt.total_sold DESC;

-- 66. Create an intermediate result that calculates total spending per customer,
--     then determine which customers spent more than the average spending.
WITH customer_totals AS (
    SELECT 
        c.customer_id,
        c.first_name,
        c.last_name,
        SUM(s.total_amount) AS total_spent
    FROM customers c
    JOIN sales s 
        ON c.customer_id = s.customer_id
    GROUP BY c.customer_id, c.first_name,c.last_name
),
average_spending AS (
    SELECT AVG(total_spent) AS avg_spent
    FROM customer_totals
)
SELECT 
    ct.customer_id,
    ct.first_name,
    ct.last_name ,
    ct.total_spent
FROM customer_totals ct, average_spending a
WHERE ct.total_spent > a.avg_spent
ORDER BY ct.total_spent DESC;

-- 67. Create an intermediate result that calculates total revenue per product,
--     then list the products ordered from highest revenue to lowest.
WITH product_revenue AS (
    SELECT 
        p.product_id,
        p.product_name,
        SUM(s.total_amount) AS total_revenue
    FROM products p
    JOIN sales s 
        ON p.product_id = s.product_id
    GROUP BY p.product_id, p.product_name
)
SELECT 
    product_id,
    product_name,
    total_revenue
FROM product_revenue
ORDER BY total_revenue DESC;

-- 68. Create an intermediate result showing monthly sales totals,
--     then determine which month had the highest revenue.
WITH monthly_sales AS (
    SELECT 
        DATE_TRUNC('month', s.sale_date) AS month,
        SUM(s.total_amount) AS total_revenue
    FROM sales s
    GROUP BY DATE_TRUNC('month', s.sale_date)
)
SELECT 
    month,
    total_revenue
FROM monthly_sales
ORDER BY total_revenue DESC
LIMIT 1;

-- 69. Create an intermediate result that calculates the number of sales per product,
--     then determine which products were purchased by more than three customers.

WITH product_sales AS (
    SELECT 
        p.product_id,
        p.product_name,
        COUNT(s.sale_id) AS total_sales,
        COUNT(DISTINCT s.customer_id) AS unique_customers
    FROM products p
    JOIN sales s 
        ON p.product_id = s.product_id
    GROUP BY p.product_id, p.product_name
)
SELECT 
    product_id,
    product_name,
    total_sales,
    unique_customers
FROM product_sales
WHERE unique_customers > 3
ORDER BY unique_customers DESC, total_sales DESC;

-- 70. Create an intermediate result showing total quantity sold per product,
--     then identify products that sold less than the average quantity sold.

WITH product_totals AS (
    SELECT 
        p.product_id,
        p.product_name,
        SUM(s.quantity_sold) AS total_sold
    FROM products p
    JOIN sales s 
        ON p.product_id = s.product_id
    GROUP BY p.product_id, p.product_name
),
average_totals AS (
    SELECT AVG(total_sold) AS avg_sold
    FROM product_totals
)
SELECT 
    pt.product_id,
    pt.product_name,
    pt.total_sold
FROM product_totals pt, average_totals at
WHERE pt.total_sold < at.avg_sold
ORDER BY pt.total_sold ASC;
-- =====================================================
-- WINDOW FUNCTION QUESTIONS
-- =====================================================

-- 71. Rank customers based on the total amount they have spent.
 select c.first_name,c.last_name, s.total_amount, dense_rank()over( order by s.total_amount desc) as ranks 
 from customers c 
 join sales s 
 on c.customer_id = s.customer_id;

-- 72. Rank products based on total quantity sold.
select p.product_name, sum(s.quantity_sold),dense_rank() over ( order by sum(s.quantity_sold))as quantity_rank 
from products p 
join sales s 
on p.product_id = s.product_id 
group by product_name;

-- 73. Identify the 3rd highest spending customer.
select first_name, last_name, total_amount
from (
    select 
        c.customer_id,
        c.first_name, 
        c.last_name,
        sum(s.total_amount) as total_amount,
        dense_rank() over (order by sum(s.total_amount) desc) as spending_rank
    from customers c
    join sales s 
        on s.customer_id = c.customer_id
    group by c.customer_id, c.first_name, c.last_name
) ranked
where spending_rank = 3;


-- 74. Identify the 2nd most expensive product.
select product_name, price
from (select product_name, price, dense_rank()over( order by price desc) as product_rank
from products)
where product_rank =2;

-- 75. Show the ranking of products within each category based on price.
select product_name, price, category, dense_rank() over (partition by category order by price desc) as price_rank
from products;

-- 76. Show the ranking of customers based on the number of purchases they made.
select c.first_name, c.last_name,sum(s.quantity_sold)as total_quantity, dense_rank()over(order by sum(s.quantity_sold)desc) as purchase_rank
from customers c 
join sales s
on c.customer_id = s.customer_id
group by c.first_name, c.last_name;

-- 77. Show the running total of sales amounts ordered by sale_date.
select sale_id,sale_date,total_amount,  sum(total_amount) over (
        order by sale_date
        rows between unbounded preceding and current row
    ) as running_total
from sales
order by sale_date;
   

-- 78. Show the previous sale amount for each sale ordered by sale_date.
select sale_id,sale_date,total_amount, lag(sale_date)over(order by sale_date desc) as previous_date
from sales;

-- 79. Show the next sale amount for each sale ordered by sale_date.
select sale_id,sale_date,total_amount, lead(sale_date)over(order by sale_date desc) as next_date
from sales;

-- 80. Divide customers into 4 groups based on total spending.

select c.customer_id,c.first_name, c.last_name,sum(s.total_amount) as total_spending,ntile(4) over (order by sum(s.total_amount) desc
    ) as spending_quartile
from customers c
join sales s 
    on s.customer_id = c.customer_id
group by c.customer_id, c.first_name, c.last_name
order by spending_quartile, total_spending desc;


- =====================================================
-- ADVANCED ANALYTICAL QUESTIONS
-- =====================================================

-- 81. Which customers bought products in more than one category?
select c.first_name,c.last_name,count(distinct p.category) as category_count
from customers c
join sales s 
    on c.customer_id = s.customer_id
join products p 
    on s.product_id = p.product_id
group by c.first_name, c.last_name
having count(distinct p.category) > 1
order by category_count desc;

-- 82. Which customers purchased products within 7 days of registering?

SELECT DISTINCT c.customer_id, c.first_name,c.last_name
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
WHERE s.sale_date <= c.registration_date + INTERVAL '7 days'
  AND s.sale_date >= c.registration_date;


-- 83. Which products have lower stock remaining than the average stock quantity?
select product_name,stock_quantity
from products
where stock_quantity< (select AVG(stock_quantity)
                       from products);

-- 84. Which customers purchased the same product more than once?
select 
    c.customer_id,
    c.first_name,
    c.last_name,
    s.product_id,
    p.product_name,
    count(*) as purchase_count
from customers c
join sales s 
    on c.customer_id = s.customer_id
join products p 
    on s.product_id = p.product_id
group by c.customer_id, c.first_name, c.last_name, s.product_id, p.product_name
having count(*) > 1
order by c.customer_id, purchase_count desc;

-- 85. Which product categories generated the highest total revenue?
select p.category, sum(s.total_amount) as total_revenue
from sales s
join products p
on s.product_id = p.product_id
group by p.category
order by total_revenue desc
limit 1;


-- 86. Which products are among the top 3 most sold products?
select p.product_name, sum(s.quantity_sold)as total_sales
from products p 
join sales s
on s.product_id = p.product_id
group by p.product_name
order by total_sales desc
limit 3;


-- 87. Which customers purchased the most expensive product?
with max_price as (
    select max(price) as highest_price
    from products
)
select 
    c.customer_id,
    c.first_name,
    c.last_name,
    p.product_id,
    p.product_name,
    p.price
from customers c
join sales s 
    on c.customer_id = s.customer_id
join products p 
    on s.product_id = p.product_id
join max_price m 
    on p.price = m.highest_price;


-- 88. Which products were purchased by the highest number of unique customers?
select  p.product_id, p.product_name, count(distinct s.customer_id) as unique_customers
from sales s
join products p 
    on s.product_id = p.product_id
group by p.product_id, p.product_name
order by unique_customers desc;

-- 89. Which customers made purchases above the average sale amount?
select c.first_name, c.last_name, sum(s.total_amount) as total_sales
from customers c
join sales s 
    on c.customer_id = s.customer_id
where s.total_amount > (
    select avg(total_amount) 
    from sales)
group by c.first_name, c.last_name, s.total_amount
order by s.total_amount desc;


-- 90. Which customers purchased more products than the average quantity purchased per customer?
select c.first_name, c.last_name,sum(s.quantity_sold) as total_quantity
from  customers c
join sales s
on s.customer_id =c.customer_id
where s.quantity_sold> (select avg(quantity_sold)
                        from sales)
  group by  c.first_name, c.last_name,quantity_sold
 order by total_quantity desc;


-- 91. Which customers rank in the top 10% of spending?
with customer_spending as (
    select 
        c.customer_id,
        c.first_name,
        c.last_name,
        sum(s.total_amount) as total_spending
    from customers c
    join sales s 
        on c.customer_id = s.customer_id
    group by c.customer_id, c.first_name, c.last_name
),
ranked as (
    select 
        customer_id,
        first_name,
        last_name,
        total_spending,
        percent_rank() over (order by total_spending desc) as spending_percent_rank
    from customer_spending
)
select *
from ranked
where spending_percent_rank <= 0.10
order by total_spending desc;

-- 92. Which products contribute to the top 50% of total revenue?
with product_revenue as (
    select 
        p.product_id,
        p.product_name,
        sum(s.total_amount) as total_revenue
    from sales s
    join products p 
        on s.product_id = p.product_id
    group by p.product_id, p.product_name
),
ranked as (
    select 
        product_id,
        product_name,
        total_revenue,
        sum(total_revenue) over (order by total_revenue desc) as cumulative_revenue,
        sum(total_revenue) over () as overall_revenue
    from product_revenue
)
select 
    product_id,
    product_name,
    total_revenue,
    cumulative_revenue,
    overall_revenue
from ranked
where cumulative_revenue <= overall_revenue * 0.5
order by total_revenue desc;
-- 93. Which customers made purchases in consecutive months?
SELECT DISTINCT customer_id
FROM (
    SELECT 
        customer_id,
        sale_date,
        LAG(sale_date) OVER ( PARTITION BY customer_id ORDER BY sale_date ) AS prev_purchase
    FROM sales 
) t
WHERE DATE_TRUNC('month', sale_date) = 
      DATE_TRUNC('month', prev_purchase) + INTERVAL '1 month';
-- 94. Which products experienced the largest difference between stock quantity and total quantity sold?
select  p.product_id, p.product_name, p.stock_quantity,
    COALESCE(SUM(s.quantity_sold), 0) AS total_sold,
    ABS(p.stock_quantity - COALESCE(SUM(s.quantity_sold), 0)) AS difference
from products p
left join sales s 
    on p.product_id = s.product_id
GROUP BY p.product_id, p.product_name, p.stock_quantity
ORDER BY difference desc
limit 1;
-- 95. Which customers have spending above the average spending of their membership tier?
WITH customer_totals AS (
    SELECT 
        c.customer_id,
        c.membership_status,
        SUM(s.total_amount) AS total_spent
    FROM customers c
    JOIN sales s 
        ON c.customer_id = s.customer_id
    GROUP BY c.customer_id, c.membership_status
),
tier_avg AS (
    SELECT 
        membership_status,
        AVG(total_spent) AS avg_spent
    FROM customer_totals
    GROUP BY membership_status
)
SELECT 
    ct.customer_id,
    ct.membership_status,
    ct.total_spent,
    ta.avg_spent
FROM customer_totals ct
JOIN tier_avg ta 
    ON ct.membership_status = ta.membership_status
WHERE ct.total_spent > ta.avg_spent
ORDER BY ct.membership_status, ct.total_spent DESC;
-- 96. Which products have higher sales than the average sales within their category?
SELECT 
    p.category,
    p.product_id,
    p.product_name,
    SUM(s.quantity_sold) AS total_sold
FROM products p
JOIN sales s 
    ON p.product_id = s.product_id
GROUP BY p.category, p.product_id, p.product_name
HAVING SUM(s.quantity_sold) > (
    SELECT AVG(category_sales) 
    FROM (
        SELECT 
            p2.category,
            p2.product_id,
            SUM(s2.quantity_sold) AS category_sales
        FROM products p2
        JOIN sales s2 
            ON p2.product_id = s2.product_id
        WHERE p2.category= p.category
        GROUP BY p2.category, p2.product_id
    ) sub
)
ORDER BY p.category, total_sold DESC;

-- 97. Which customer made the largest single purchase relative to their total spending?
SELECT 
    customer_id,
    total_spent,
    max_single_purchase,
    ROUND(max_single_purchase::numeric / total_spent, 2) AS relative_share
FROM (
    SELECT 
        c.customer_id,
        SUM(s.total_amount) AS total_spent,
        MAX(s.total_amount) AS max_single_purchase
    FROM customers c
    JOIN sales s 
        ON c.customer_id = s.customer_id
    GROUP BY c.customer_id
) AS t
ORDER BY relative_share DESC
LIMIT 1;


-- 98. Which products rank among the top 3 most sold products within each category?

SELECT 
    category,
    product_id,
    product_name,
    total_sold,
    rank_in_category
FROM (
    SELECT 
        p.category,
        p.product_id,
        p.product_name,
        SUM(s.quantity_sold) AS total_sold,
        dense_rank() OVER (
            PARTITION BY p.category
            ORDER BY SUM(s.quantity_sold) DESC
        ) AS rank_in_category
    FROM products p
    JOIN sales s 
        ON p.product_id = s.product_id
    GROUP BY p.category, p.product_id, p.product_name
) ranked
WHERE rank_in_category <= 3
ORDER BY category, rank_in_category;

-- 99. Which customers are tied for the highest total spending?
select c.first_name, c.last_name,sum(s.total_amount)as total_spending,dense_rank()over(order by sum(s.total_amount)desc )as amount_rank
from customers c
join sales s
on c.customer_id =s.customer_id
group by c.first_name, c.last_name
limit 1;
-- 100. Which products generated sales every year present in the dataset?

SELECT 
    p.product_id,
    p.product_name
FROM products p
JOIN sales s 
    ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
HAVING COUNT(DISTINCT EXTRACT(YEAR FROM s.sale_date)) = (
    SELECT COUNT(DISTINCT EXTRACT(YEAR FROM sale_date))
    FROM sales
)
ORDER BY p.product_name;


































