-- Q1: Total Orders, Sales, Profit
SELECT COUNT(*) as total_orders, SUM(Sales) as total_sales, SUM(Profit) as total_profit FROM orders;

-- Q2: Top 5 Products
SELECT Product_Name, SUM(Sales) as sales FROM orders GROUP BY Product_Name ORDER BY sales DESC LIMIT 5;

-- Q3: Category wise
SELECT Category, SUM(Sales) as sales, SUM(Profit) as profit FROM orders GROUP BY Category ORDER BY sales DESC;

-- Q4: Region wise
SELECT Region, SUM(Sales) as sales FROM orders GROUP BY Region ORDER BY sales DESC;

-- Q5: Monthly Trend
SELECT strftime('%Y-%m', Order_Date) as month, SUM(Sales) as sales FROM orders GROUP BY month ORDER BY month;

-- Q6: Top Customers RANK
SELECT Customer_Name, SUM(Sales) as sales, RANK() OVER (ORDER BY SUM(Sales) DESC) as rank_no FROM orders GROUP BY Customer_Name LIMIT 5;

-- Q7: CTE Loss Products
WITH loss_products AS (SELECT Product_Name, SUM(Profit) as profit FROM orders GROUP BY Product_Name) SELECT * FROM loss_products WHERE profit < 0 ORDER BY profit LIMIT 5;

-- Q8: Above Avg Orders
SELECT COUNT(*) as above_avg_orders FROM orders WHERE Sales > (SELECT AVG(Sales) FROM orders);

-- Q9: HAVING
SELECT Category, AVG(Sales) as avg_sales FROM orders GROUP BY Category HAVING AVG(Sales) > 200;

-- Q10: Segmentation
SELECT CASE WHEN Sales > 1000 THEN 'High Value' WHEN Sales > 500 THEN 'Medium' ELSE 'Low' END as segment, COUNT(*) as customers FROM (SELECT Customer_Name, SUM(Sales) as Sales FROM orders GROUP BY Customer_Name) GROUP BY segment;