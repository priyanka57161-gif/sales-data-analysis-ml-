
-- SQL Sales Data Analysis Project

CREATE TABLE Sales (
    Sale_ID INT,
    Product VARCHAR(50),
    Quantity INT,
    Price INT
);

-- Insert sales records
INSERT INTO Sales VALUES
(1, 'Laptop', 2, 50000),
(2, 'Mobile', 5, 15000),
(3, 'Tablet', 3, 20000),
(4, 'Laptop', 1, 50000),
(5, 'Mobile', 4, 15000);

-- Display all sales records
SELECT * FROM Sales;

-- Calculate total revenue
SELECT SUM(Quantity * Price) AS Total_Revenue
FROM Sales;

-- Product-wise sales analysis
SELECT
    Product,
    SUM(Quantity) AS Total_Quantity,
    SUM(Quantity * Price) AS Total_Sales
FROM Sales
GROUP BY Product;

-- Identify best-selling product
SELECT Product, SUM(Quantity) AS Total_Quantity
FROM Sales
GROUP BY Product
ORDER BY Total_Quantity DESC
LIMIT 1;
