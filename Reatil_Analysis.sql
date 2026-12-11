use retail_analysis;
select * from online_retail;
SELECT count(*) FROM retail_analysis.online_retail;
SELECT COUNT(*) AS total_rows FROM retail_analysis.online_retail;
-- 1. Total revenue
select round(sum(SalesAmount),2) as Total_Revenue from online_retail;
-- 2. Total Orders
Select COUNT(DISTINCT InvoiceNo) AS Total_Orders FROM online_retail;
-- 3. Top 10 selling products
select Description , sum(Quantity) as Total_Quantity from online_retail group by Description order by Total_Quantity desc limit 10 ;
-- 4. Top 10 countries by revenue
select Country, round(sum(SalesAmount),2) as Total_Revenue from online_retail group by Country order by Total_Revenue desc limit 10 ;
-- 5. Top 10 customers
select CustomerID,round(sum(SalesAmount),2) as Total_Revenue from online_retail where CustomerID is not null group by CustomerID order by Total_Revenue desc limit 10 ;
-- 6. Calculate monthly revenue
Select Month, sum(SalesAmount) as Revenue from online_retail group by Month order by Month asc;
-- 7. Average order value
select round(sum(SalesAmount)/count(Distinct InvoiceNo),2) as Average_value from online_retail;

