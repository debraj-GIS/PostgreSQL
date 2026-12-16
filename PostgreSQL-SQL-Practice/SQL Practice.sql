
-- -- 1. Customers
-- CREATE TABLE customers (
--     customer_id INT PRIMARY KEY,
--     customer_name VARCHAR(100),
--     email VARCHAR(150),
--     city VARCHAR(50),
--     signup_date DATE
-- );

-- -- 2. Products
-- CREATE TABLE products (
--     product_id INT PRIMARY KEY,
--     product_name VARCHAR(100),
--     category VARCHAR(50),
--     unit_price NUMERIC(10,2),
--     stock_quantity INT
-- );

-- -- 3. Departments
-- CREATE TABLE departments (
--     department_id INT PRIMARY KEY,
--     department_name VARCHAR(100),
--     location VARCHAR(50)
-- );

-- -- 4. Orders
-- CREATE TABLE orders (
--     order_id INT PRIMARY KEY,
--     customer_id INT REFERENCES customers(customer_id),
--     order_date DATE,
--     order_status VARCHAR(30)
-- );

-- -- 5. Order Items
-- CREATE TABLE order_items (
--     order_item_id INT PRIMARY KEY,
--     order_id INT REFERENCES orders(order_id),
--     product_id INT REFERENCES products(product_id),
--     quantity INT
-- );

-- -- 6. Payments
-- CREATE TABLE payments (
--     payment_id INT PRIMARY KEY,
--     order_id INT REFERENCES orders(order_id),
--     payment_date DATE,
--     amount NUMERIC(10,2),
--     payment_method VARCHAR(50),
--     payment_status VARCHAR(30)
-- );

-- -- 7. Employees
-- CREATE TABLE employees (
--     employee_id INT PRIMARY KEY,
--     employee_name VARCHAR(100),
--     department_id INT REFERENCES departments(department_id),
--     salary NUMERIC(10,2),
--     hire_date DATE,
--     manager_id INT REFERENCES employees(employee_id)
-- );

-- A. SELECT – Basic queries
-- 1.	Display all records from the customers table.
Select * From customers

-- 2.	Display all records from the products table.
Select * From products

-- 3.	Display only customer names and cities.
Select customer_name, city From customers

-- 4.	Display product names and their prices.
Select product_name, unit_price From products

-- 5.	Display employee names and salaries.
Select employee_name, salary From employees

-- 6.	Display order IDs and order dates.
Select order_id, order_date from orders

-- 7.	Display payment IDs and payment amounts.
Select payment_id, amount From payments 

-- 8.	Display department names and locations.
Select department_name, location from departments

-- 9.	Display only the first five customers.
Select customer_name From customers
Limit 5

-- 10.	Display the first ten products.
Select product_name from products
Limit 10


-- B. DISTINCT – Unique values
-- 11.	Find all unique customer cities.
Select Distinct city From customers

-- 12.	Find all unique product categories.
Select Distinct category from products

-- 13.	Find all unique order statuses.
Select Distinct order_status From orders

-- 14.	Find all unique payment methods.
Select Distinct payment_method from payments

-- 15.	Find all unique payment statuses.
Select Distinct payment_status from payments

-- 16.	Find all unique department locations.
Select Distinct location From departments

-- 17.	Count the number of unique customer cities.
Select Count(Distinct city) as total_unique_city from customers

-- 18.	Find how many different product categories exist.
Select Count(Distinct category) As total_category From  products


-- C. WHERE – Filtering
-- 19.	Find customers from Kolkata.
Select * From customers
Where city = 'Kolkata'

-- 20.	Find customers from Delhi.
Select * From customers
Where city = 'Delhi'

-- 21.	Find products costing more than ₹2,000.
Select * From products
Where unit_price > 2000

-- 22.	Find products costing less than ₹1,000.
Select * From products
Where unit_price < 1000

-- 23.	Find employees earning more than ₹50,000.
Select * From employees
Where salary > 50000

-- 24.	Find employees earning exactly ₹50,000.
Select * From Employees
Where salary = 50000

-- 25.	Find orders with Delivered status.
Select * From orders
Where order_status = 'Delivered'

-- 26.	Find payments with Paid status.
Select * From Payments
Where payment_status =  'Paid'

-- 27.	Find products with stock quantity greater than 50.
Select * From products
Where stock_quantity > 50

-- 28.	Find customers who registered after 1 January 2023.
Select * From customers
Where signup_date > '2023-01-01'


-- D. AND, OR, NOT – Multiple conditions
-- 29.	Find customers from Kolkata AND Delhi? (Understand why this condition cannot match one city.)
Select * From customers
Where city = 'Kolkata' And city = 'Delhi'  -- Not result found not match both condition

-- 30.	Find customers from Kolkata OR Delhi.
Select * From customers
Where city = 'Kolkata' Or city = 'Delhi'

-- 31.	Find products costing more than ₹1,000 AND having stock greater than 30.
Select * From products
Where unit_price = 1000 or stock_quantity > 30

-- 32.	Find employees earning more than ₹50,000 AND belonging to department 20.
Select * From employees
Where salary > 50000 And department_id = 20

-- 33.	Find orders that are not Cancelled.
Select * From orders
Where order_status != 'Cancelled'

-- 34.	Find payments that are not Refunded.
Select * From payments
Where payment_status <> 'Refunded'

-- 35.	Find products that are NOT in the Electronics category.
Select * From products
Where category <> 'Electronics'

-- 36.	Find customers who are from Kolkata OR Bengaluru AND registered after June 2023.
Select * From customers
Where (city = 'Kolkata' OR city = 'Bengaluru') And signup_date > '2023-06-30'


-- E. ORDER BY – Sorting
-- 37.	Sort products by price in ascending order.
Select * From products
Order By unit_price ASC 

-- 38.	Sort products by price in descending order.
Select * From products
Order By unit_price DESC 

-- 39.	Sort employees by salary from highest to lowest.
Select * From Employees
Order By Salary DESC

-- 40.	Sort customers by signup date.
Select * From customers
Order By signup_date 

-- 41.	Sort orders by order date from newest to oldest.
Select * From orders
Order By order_date ASC

-- 42.	Sort products by category and then price.
Select * From products
Order By category ASC, unit_price ASC

-- 43.	Find the five most expensive products.
Select * From Products
Order By unit_price DESC
Limit 5

-- 44.	Find the five lowest-paid employees.
Select * From employees
Order By salary ASC
Limit 5


-- F. LIMIT and OFFSET
-- 45.	Display the first five customers.
Select * From customers
Limit 5

-- 46.	Display the next five customers using OFFSET.
Select * From customers
Order By customer_id ASC
Limit 5 Offset 5

-- 47.	Find the three most expensive products.
Select * From products
Order By unit_price DESC
Limit 3

-- 48.	Find the second page of products with five records per page.
Select * From products
Order By product_id ASC
Limit 5 Offset 5

-- 49.	Display the top three highest-paid employees.
Select * From employees
Order By salary DESC 
Limit 3

-- 50.	Display the last five orders based on order date.
Select * From orders
Order By order_date DESC
Limit 5


-- G. BETWEEN, IN, LIKE
-- 51.	Find products priced between ₹1,000 and ₹10,000.
Select * From products
Where unit_price Between 1000 And 10000

-- 52.	Find employees earning between ₹40,000 and ₹70,000.
Select * From  Employees 
Where salary Between 40000 And 70000

-- 53.	Find customers from Kolkata, Delhi and Mumbai.
Select * From customers
Where city In ('Kolkata', 'Delhi', 'Mumbai')

-- 54.	Find orders with status Delivered, Shipped or Pending.
Select * From orders
Where order_status In ('Delivered', 'Shipped', 'Pending')

-- 55.	Find customer names starting with 'A'.
Select * From customers
Where customer_name Like 'A%'

-- 56.	Find customer names ending with 'a'.
Select * From customers
Where customer_name Like '%a'

-- 57.	Find customer names containing 'an'.
Select * From Customers
Where customer_name Like '%an%'

-- 58.	Find products containing the word 'Desk'.
Select * From Products
Where product_name Like '%Desk%';

-- 59.	Find emails ending with 'email.com'.
Select * From customers
Where email Like '%email.com';

-- 60.	Find products whose names have exactly six characters.
Select * From products
Where product_name Like '______';

-- H. NULL and aliases
-- 61.	Find employees who have no manager.
Select * From employees
Where manager_id Is NULL

-- 62.	Find employees who have a manager.
Select * From employees
Where manager_id Is NOT NULL

-- 63.	Display customer names with an alias name.
Select customer_name AS name From customers

-- 64.	Display product prices with an alias price.
Select unit_price as price From products

-- 65.	Display salary as monthly_salary after dividing annual salary by 12.
Select Round(salary/12.0, 2) as monthly_salary 
From employees

-- 66.	Find records where the manager_id is NULL.
Select * From employees
Where manager_id Is NULL

-- 67.	Replace NULL manager IDs with 0 in the output using COALESCE.
Select employee_id, employee_name, 
Coalesce(manager_id, 0) AS manager_id
From employees


-- I. Aggregate Functions
-- 68.	Count the total number of customers.
Select Count(*) AS total_employee From customers
 
-- 69.	Count the total number of products.
Select Count(*) AS product_count From products

-- 70.	Find the average product price.
Select Round(AVG(unit_price),2) as avg_product_price From products

-- 71.	Find the maximum product price.
Select Max(unit_price) AS max_price From products

-- 72.	Find the minimum product price.
Select Min(unit_price) AS min_price From products

-- 73.	Calculate the total stock quantity.
Select Sum(stock_quantity) AS total_stock_quantity From products

-- 74.	Calculate the total employee salary.
Select Sum(Salary) AS Total_Emp_Salary From employees

-- 75.	Find the average employee salary.
Select Round(AVG(salary),2) AS Avg_emp_salary From employees

-- 76.	Find the total payment amount.
Select Sum(amount) AS Total_payment_amount From payments

-- 77.	Count the total number of orders.
Select Count(*) AS total_orders From orders


-- J. GROUP BY
-- 78.	Count customers in each city.
Select city, Count(*) AS total_customer From customers
Group By city
Order By total_customer

-- 79.	Count products in each category.
Select category, Count(*) AS Product_count From products
Group by category
order by product_count ASC

-- 80.	Find the average product price in each category.
Select category, Round(AVG(unit_price), 2) AS price From products
Group BY category
Order By price ASC

-- 81.	Find the maximum product price in each category.
Select category, Max(unit_price) AS max_price From products
Group By category
Order By max_price ASC

-- 82.	Find the minimum employee salary in each department.
Select department_id, Min(salary) as min_salary From employees
Group By department_id
Order BY department_id

-- 83.	Calculate the average salary in each department.
Select department_id, Round(AVG(salary),2) AS Avg_salary From employees
Group By department_id
Order By department_id

-- 84.	Count orders by order status.
Select order_status, Count(*) AS order_count From Orders
Group By order_status
Order By order_count ASC

-- 85.	Count payments by payment method.
Select payment_method, Count(*) AS count_payment From payments
Group By payment_method
Order BY count_payment

-- 86.	Calculate total payment amount by payment status.
Select payment_status, Sum(amount) AS total_payment_amount From payments
Group By payment_status
Order By total_payment_amount

-- 87.	Count employees in each department.
Select department_id, Count(*) AS employee_count From employees
Group By department_id
Order By employee_count ASC


-- K. HAVING
-- 88.	Find cities having more than one customer.
Select City, Count(*) AS customer_count From Customers
Group By city
Having Count(*) > 1

-- 89.	Find product categories having more than two products.
Select category, Count(*) AS product_count From products
Group By category
Having Count(*) > 2

-- 90.	Find departments having an average salary greater than ₹50,000.
Select department_id, Round(AVG(salary), 2) as avg_salary From employees
Group By department_id
Having AVG(salary) > 50000

-- 91.	Find order statuses having more than three orders.
Select order_status, Count(*) AS order_count From Orders
Group By order_status
Having Count(*) > 3

-- 92.	Find payment methods having more than five transactions.
Select payment_method, Count(*) AS transaction_count From payments
Group By payment_method
Having Count(*) > 5

-- 93.	Find departments with more than two employees.
Select department_id, Count(*) AS employee_count From employees
Group BY department_id
Having Count(*) > 2

-- 94.	Find customers who have placed more than one order.
Select customer_id, Count(order_id) AS order_count From orders
Group By customer_id
Having Count(order_id) > 1
Order by customer_id ASC


-- L. CASE WHEN
-- 95.	Categorize products as Cheap, Moderate and Expensive based on price.
Select product_name, unit_price, 
Case
	When unit_price < 1000 Then 'Cheap'
	When unit_price Between 1000 And 50000 Then 'Moderate'
	Else 'Expensive'
End AS price_category
From products

-- 96.	Categorize employees into Low, Medium and High salary groups.
Select employee_name, salary, 
	Case
		When salary < 50000 Then 'Low'
		When salary Between 50000 And 70000 Then 'Medium'
		Else 'High Salary'
	End AS salary_category
From employees

-- 97.	Categorize orders as Completed or Not Completed.
Select order_id, order_status,
	Case
		When order_status = 'Delivered' Then 'Completed'
		Else 'Not Completed'
	End AS Status_category
From orders

-- 98.	Create a stock status column: Low Stock, Medium Stock and High Stock.
Select category, stock_quantity,
	Case 
		When stock_quantity < 50 Then 'Low Stock'
		When stock_quantity Between 50 And 100 Then 'Medium Stock'
		Else 'High Stock'
	End AS stock_status 
from products

-- 99.	Categorize payments as Successful, Pending and Failed/Refunded.
SELECT payment_id, order_id, amount, payment_method, payment_status,
    CASE
        WHEN payment_status = 'Paid' THEN 'Successful'
        WHEN payment_status = 'Pending' THEN 'Pending'
        WHEN payment_status IN ('Failed', 'Refunded') THEN 'Failed/Refunded'
        ELSE 'Unknown'
    END AS payment_category
FROM payments

-- 100.	Calculate employee salary grades using CASE WHEN.
SELECT employee_id, employee_name, salary,
    CASE
        WHEN salary < 50000 THEN 'Grade C'
        WHEN salary BETWEEN 50000 AND 60000 THEN 'Grade B'
        ELSE 'Grade A'
    END AS salary_grade
FROM employees
ORDER BY salary DESC

-- 101.	Create a column showing whether each product is available or out of stock.
SELECT product_id, product_name, stock_quantity,
    CASE
        WHEN stock_quantity > 0 THEN 'Available'
        ELSE 'Out of Stock'
    END AS stock_status
FROM products


-- M. INNER JOIN
-- 102.	Display customer names with their order IDs.
Select c.customer_name, o.order_id From customers AS c
Inner Join orderS as o
ON c.customer_id = o.customer_id

-- 103.	Display product names with their order quantities.
Select p.product_name, Sum(o.quantity) AS quantity From products AS p
Inner Join order_items AS o
ON p.product_id = o.product_id
Group By p.product_name
Order By quantity ASC

-- 104.	Display employee names with department names.
Select e.employee_name, d.department_name From employees AS e
Inner Join departments AS d
ON e.department_id = d.department_id
Order By department_name ASC

-- 105.	Display order IDs, customer id with payment amounts.
Select o.order_id, o.customer_id, p.amount From payments AS p
Inner Join orders AS o
ON p.order_id = o.order_id
Order By o.customer_id ASC

-- 106.	Display customer names with their order dates.
Select c.customer_name, o.order_date From customers AS c
Inner Join orders AS o
ON c.customer_id = o.customer_id

-- 107.	Display product names, prices and quantities purchased.
Select p.product_name, p.unit_price, o.quantity From products AS p
Inner Join order_items AS o
ON p.product_id = o.product_id
Order By p.unit_price ASC

-- 108.	Display employee names with their department locations.
Select e.employee_name, d.location From employees AS e
Inner Join departments AS d
ON e.department_id = d.department_id
Order By e.employee_name ASC


-- N. LEFT JOIN and RIGHT JOIN
-- 109.	Display all customers and their orders, including customers without orders.
Select
	c.customer_id, 
	c.customer_name, 
	o.order_id, 
	o.order_date, 
	o.order_status 
From customers AS c
Left Join orders AS o
	ON c.customer_id = o.customer_id
Order By c.customer_id

-- 110.	Find customers who have never placed an order.
Select 
	c.customer_name, 
	c.email 
From customers AS c
Left Join orders AS o
	ON c.customer_id = o.customer_id
Where o.order_id Is NULL

-- 111.	Display all products and their order quantities, including products never ordered.
Select 
	p.product_id, 
	p.product_name,
	o.quantity
From products AS p
Left Join order_items AS o
	ON p.product_id = o.product_id
Where p.product_id Is Null

-- 112.	Find products that have never been purchased.
Select 
	p.product_id, 
	p.product_name 
From products AS p
Left Join order_items AS o
	ON p.product_id = o.product_id
Where p.product_id Is Null

-- 113.	Display all departments and their employees.
Select 
	d.department_id, 
	d.department_name, 
	e.employee_name
From departments AS d
Right Join employees AS e
	ON e.department_id = d.department_id

-- 114.	Find departments that have no employees.
Select 
	d.department_id, 
	d.department_name, 
	e.employee_name
From departments AS d
Right Join employees AS e
	ON e.department_id = d.department_id
Where d.department_id Is Null

-- 115.	Display all orders and their payment information.
Select 
	o.order_id,
	p.payment_id,
	p.payment_date,
	p.amount,
	p.payment_method,
	p.payment_status
From orders AS o
Right Join payments AS p
	ON o.order_id = p.order_id

-- 116.	Find orders without payment records.
Select 
	o.order_id,
	p.payment_id,
	p.payment_date,
	p.amount,
	p.payment_method,
	p.payment_status
From orders AS o
Right Join payments AS p
	ON o.order_id = p.order_id
Where p.payment_id Is Null

-- O. Multiple Table JOIN
-- 117.	Display customer name, order ID, product name and quantity.
Select 
	c.customer_name, 
	o.order_id, 
	p.product_name,
	oi.quantity
From Customers AS c
Inner Join orders AS o
	ON c.customer_id = o.customer_id
Inner Join order_items AS oi
	ON o.order_id = oi.order_id	
Inner Join products AS p
	ON oi.product_id = p.product_id

-- 118.	Display customer name, product name and total item quantity.
Select
	c.customer_name,
	p.product_name,
	Sum(oi.quantity) AS quantity
From customers AS c
Inner Join orders AS o
	ON c.customer_id = o.customer_id
Inner Join order_items AS oi
	ON o.order_id = oi.order_id
Inner Join products AS p
	ON oi.product_id = p.product_id
Group by c.customer_name, p.product_name

-- 119.	Calculate total order value for every order.
Select 
	o.order_id,
	Sum(p.amount) AS Order_value
From orders AS o
Inner Join payments AS p
	ON o.order_id = p.order_id
Group By o.order_id
Order By order_id

-- 120.	Display customer name, order date, product name and payment status.
Select 
	c.customer_name,
	o.order_date,
	p.product_name,
	py.payment_status
From customers AS c
Inner Join orders AS o
	ON c.customer_id = o.customer_id
Inner Join payments AS py
	ON o.order_id = py.order_id
Inner Join order_items AS oi
	ON o.order_id = oi.order_id
Inner Join products AS p
	ON oi.product_id = p.product_id
	
-- 121.	Display employee name, department name and department location.
Select 
	e.employee_name,
	d.department_name,
	d.location
From employees AS e
Inner Join departments AS d
	ON e.department_id = d.department_id

-- 122.	Calculate total revenue by customer.
Select 
	c.customer_name,
	Sum(p.unit_price * oi.quantity) AS total_revenue
From customers AS c
Inner Join orders AS o
	ON c.customer_id = o.customer_id
Inner Join order_items AS oi
	ON o.order_id = oi.order_id
Inner Join products AS p 
	ON oi.product_id = p.product_id
Group By c.customer_name

-- 123.	Find the most purchased products using orders and order_items.
Select 
	p.product_name,
	Sum(oi.quantity) AS total_products
From products AS p
Inner Join order_items AS oi
	ON p.product_id = oi.product_id
Group By p.product_name
Order By total_products DESC
Limit 1

-- 124.	Display customer name, order ID, payment amount and payment method.
Select 
	c.customer_name,
	o.order_id,
	py.amount,
	py.payment_method
From customers AS c
Inner Join orders AS o
	ON c.customer_id = o.customer_id
Inner Join payments AS py
	ON o.order_id = py.order_id


-- P. Date and Time Functions
-- 125.	Find customers who registered in 2023.
Select * From customers
Where signup_date Between '2023-01-01' And '2023-12-31'

-- 126.	Extract the year from order_date.
Select 
	order_id, 
	order_date, 
	Extract(Year From order_date) AS order_year
From orders 

-- 127.	Extract the month from order_date.
Select
	order_id,
	order_date,
	Date_Part('month', Order_date) AS Order_Month,
	To_Char(order_date, 'Mon') AS Months_char
From orders

-- 128.	Count orders placed in each month.
Select
	To_Char(order_date, 'Mon') AS Months_char,
	Count(*) AS Count_order
From orders
Group BY Months_char

-- 129.	Find orders placed during the first quarter.
SELECT * FROM orders
WHERE EXTRACT(QUARTER FROM order_date) = 1
ORDER BY order_date

-- 130.	Calculate monthly revenue.


-- 131.	Find the earliest order date.
-- 132.	Find the latest order date.
-- 133.	Calculate the number of days between signup_date and order_date.
-- 134.	Group orders by year and month.




