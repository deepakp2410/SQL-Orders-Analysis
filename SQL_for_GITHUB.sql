CREATE TABLE Orders (
    OrderID INT,
    CustomerName VARCHAR(50),
    Product VARCHAR(50),
    Quantity INT,
    Price DECIMAL(8,2),
    OrderDate DATE
);

DROP TABLE Orders

SELECT * FROM Orders;

INSERT INTO Orders VALUES
(1, 'Aman', 'Laptop', 2, 55000.00, '2024-12-01'),
(2, 'Riya', 'Tablet', 1, 30000.00, '2024-12-02'),
(3, 'Karan', 'Laptop', 1, 55000.00, '2024-12-05'),
(4, 'Aman', 'Smartphone', 3, 20000.00, '2024-12-07'),
(5, 'Riya', 'Tablet', 2, 30000.00, '2024-12-08'),
(6, 'Karan', 'Laptop', 2, 55000.00, '2024-12-10'),
(7, 'Sneha', 'Smartphone', 1, 20000.00, '2024-12-11');

SELECT * FROM Orders;

-- Q1. Calculate the total revenue generated (Quantity * Price).
SELECT SUM (Quantity * Price) AS TotalRevenue
FROM Orders;

-- Q2. Find the average price of all products.
SELECT AVG (Price) AS AvgPrice
FROM Orders;

-- Q3. Count the total number of orders.
SELECT COUNT (*) AS orders
FROM Orders;

-- Q4. Find the maximum and minimum quantity ordered.
SELECT MAX (Quantity) AS Max_orders,
	MIN (Quantity) AS Min_orders
FROM Orders;

-- Q5. Show total quantity ordered by each customer.
SELECT CustomerName, SUM(Quantity) AS TotalQty
FROM Orders
GROUP BY CustomerName;

-- Q6. Display all customer names in uppercase.
SELECT UPPER (CustomerName) AS Upper_Case
FROM Orders;

-- Q7. Show product names and their lengths.
SELECT Product, 
LENGTH (Product) AS LengthOfProduct
FROM Orders;

-- Q8. Extract the first 3 characters of each product.
SELECT Product, SUBSTRING (Product, 1, 3) AS Extract_names
FROM Orders;

-- Q9. Concatenate CustomerName and Product with a hyphen.
SELECT CustomerName, Product,
CONCAT(CustomerName, '-', Product) AS CustomerProduct
FROM Orders;

-- Q10. Replace the word "Laptop" with "Notebook" in the Product column.
SELECT Product,
REPLACE (Product, 'Laptop', 'Notebook') AS New_Name
FROM Orders;

-- Q11. Show the current date.
SELECT NOW() AS Current_DateTime;

-- Q12. Show the number of days since each order was placed.
SELECT Product, OrderDate, CURRENT_DATE,
(CURRENT_DATE - OrderDate) AS DaysAgo
FROM Orders;

-- Q13. Extract the day, month, and year from the order date.
SELECT OrderID, 
	EXTRACT (DAY FROM OrderDate) AS Day,
	EXTRACT (MONTH FROM OrderDate) AS Month,
	EXTRACT (YEAR FROM OrderDate) AS Year
FROM Orders;

-- Q14. Show only those orders placed in December 2024 with day.
SELECT * FROM Orders
WHERE EXTRACT (DAY FROM OrderDate) = 5
AND EXTRACT (YEAR FROM OrderDate) = 2024;

--OR (For Month)
SELECT * FROM Orders
WHERE EXTRACT(MONTH FROM OrderDate) = 12
AND EXTRACT(YEAR FROM OrderDate) = 2024;

-- Q15. Display order age in full years from today's date.
SELECT OrderID, Product, OrderDate, CURRENT_DATE, AGE(CURRENT_DATE, OrderDate) AS OrderAge
FROM Orders;

-- Q16. Display High if quantity ≥ 2, else Low.
SELECT Product, Quantity,
	CASE
		WHEN QUantity >= 2 THEN 'HIGH'
		ELSE 'LOW'
	END AS Display
FROM Orders;

-- Q17. Use COALESCE to return "No Name" if CustomerName is NULL.
SELECT COALESCE(CustomerName, 'No Name') AS SafeName
FROM Orders;
