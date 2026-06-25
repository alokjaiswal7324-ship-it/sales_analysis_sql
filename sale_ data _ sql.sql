create table sales
		 
		( order_id int PRIMARY KEY not null,
		 order_date date,
		 customer_id varchar(50),
		 customer_name varchar(50) not null,
		 city varchar (50),
		 product varchar(50) not null,
		 category varchar (50) not null,
		 quantity int not null,
		 unit_price decimal(10,2) not null,
		 total_sales decimal (10,2) not null);

		 select * from sales;
INSERT INTO Sales
(Order_ID, Order_Date, Customer_ID, Customer_Name, City, Product, Category, Quantity, Unit_Price, Total_Sales)
VALUES
(1001, '2025-01-05', 'C001', 'Amit Sharma', 'Delhi', 'Laptop', 'Electronics', 1, 55000, 55000),

(1002, '2025-01-06', 'C002', 'Priya Singh', 'Mumbai', 'Mobile Phone', 'Electronics', 2, 18000, 36000),

(1003, '2025-01-06', 'C003', 'Rahul Kumar', 'Bangalore', 'Office Chair', 'Furniture', 3, 4500, 13500),

(1004, '2025-01-07', 'C004', 'Neha Verma', 'Pune', 'Printer', 'Electronics', 1, 12000, 12000),

(1005, '2025-01-08', 'C005', 'Arjun Patel', 'Ahmedabad', 'Desk', 'Furniture', 2, 8000, 16000),

(1006, '2025-01-09', 'C006', 'Sneha Gupta', 'Delhi', 'Monitor', 'Electronics', 2, 15000, 30000),

(1007, '2025-01-10', 'C007', 'Vikas Yadav', 'Jaipur', 'Keyboard', 'Accessories', 5, 1200, 6000),

(1008, '2025-01-11', 'C008', 'Anjali Mishra', 'Lucknow', 'Mouse', 'Accessories', 10, 500, 5000),

(1009, '2025-01-12', 'C009', 'Rohit Jain', 'Chennai', 'Tablet', 'Electronics', 2, 22000, 44000),

(1010, '2025-01-13', 'C010', 'Pooja Roy', 'Kolkata', 'Bookshelf', 'Furniture', 1, 9000, 9000),

(1011, '2025-01-14', 'C011', 'Karan Gupta', 'Delhi', 'Laptop', 'Electronics', 1, 60000, 60000),

(1012, '2025-01-15', 'C012', 'Meera Das', 'Mumbai', 'Mobile Phone', 'Electronics', 1, 25000, 25000),

(1013, '2025-01-16', 'C013', 'Saurabh Singh', 'Bangalore', 'Desk', 'Furniture', 1, 8500, 8500),

(1014, '2025-01-17', 'C014', 'Riya Kapoor', 'Pune', 'Printer', 'Electronics', 2, 11000, 22000),

(1015, '2025-01-18', 'C015', 'Deepak Kumar', 'Hyderabad', 'Monitor', 'Electronics', 3, 14000, 42000);

1---total sales 

select sum(total_sales) as total_sales from sales;

2----total orders

select count(order_id) as total_orders from sales;

3---average order value

select avg(total_sales) / count(order_id) as average_order_value from sales;

4---top 10 customers 



SELECT
Customer_ID,
Customer_Name,
SUM(Total_Sales) AS Total_Revenue
FROM Sales
GROUP BY Customer_ID, Customer_Name
ORDER BY Total_Revenue DESC
LIMIT 10;

5----top selling products 
SELECT
Product,
SUM(Quantity) AS Total_Quantity_Sold
FROM Sales
GROUP BY Product
ORDER BY Total_Quantity_Sold DESC;








 