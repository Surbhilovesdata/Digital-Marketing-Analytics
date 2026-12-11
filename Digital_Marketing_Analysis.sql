USE DigitalMarketAnalytics;
GO
SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_TYPE='BASE TABLE';
SELECT TOP 10 * FROM customers;
SELECT COUNT(*) AS Total_Rows FROM campaigns;
SELECT DB_NAME() AS Current_Database;
 SELECT COUNT(*) AS Total_Ordes,COUNT(DISTINCT order_id) AS Unique_Order_IDs
FROM orders;
SELECT COUNT(*) AS Total_Ordes,COUNT(DISTINCT order_id) AS Unique_Order_IDs
FROM orders;
SELECT COLUMN_NAME,DATA_TYPE FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='customers';
SELECT TABLE_NAME,COLUMN_NAME,DATA_TYPE FROM INFORMATION_SCHEMA.COLUMNS ORDER BY TABLE_NAME,ORDINAL_POSITION;
=============
--PRIMARY KEY VALIDATION:Not Null+Unique
--All three counts are equal,customer_id
--pass the uniqueness and NULL checks
SELECT 'customers' ,COUNT(*) AS Total_Rows,COUNT(DISTINCT customer_id) AS Unique_Customer_IDs,COUNT(customer_id) AS Non_Null_Customer_IDs FROM customers

SELECT 'campaigns' ,COUNT(*) ,COUNT(DISTINCT campaign_id) ,COUNT(campaign_id)  FROM campaigns
 
SELECT 'orders' ,COUNT(*) ,COUNT(DISTINCT order_id) ,COUNT(order_id)  FROM orders

SELECT 'order_items' ,COUNT(*) ,COUNT(DISTINCT order_item_id) ,COUNT(order_item_id) FROM order_items
 
SELECT 'products' ,COUNT(*) ,COUNT(DISTINCT product_id) ,COUNT(product_id) FROM products
SELECT 'touchpoints',COUNT(*),COUNT(DISTINCT touchpoint_id),COUNT(touchpoint_id) FROM touchpoints

SELECT 'customer_churn_snapshot',COUNT(*),COUNT(DISTINCT customer_id) FROM customer_churn_snapshot
SELECT 'campaign_daily_performance',COUNT(*),COUNT(DISTINCT CONCAT(campaign_id,'|',CONVERT(VARCHAR(10),[date],23))),COUNT(campaign_id) FROM campaign_daily_performance;
ALTER TABLE dbo.customers ADD CONSTRAINT PK_customers PRIMARY KEY (customer_id);
ALTER TABLE dbo.orders ADD CONSTRAINT PK_orders PRIMARY KEY( order_id);
==========================================================================================================
DATASET OVERVIEW:TOTAL RECORDS
/*Q1.How many records are present in each table?*/
SELECT COUNT(*) AS Total_Customers FROM customers;
--Result:10,000 customers
--Total number of orders
SELECT COUNT(*) Total_Orders FROM orders;
--Result: 9,258 orders
--How many market campaigns are available in dataset?
SELECT COUNT(*) Total_Campaigns FROM campaigns;
--Result: 30 campaigns
--How many daily performance records are available?
SELECT COUNT(*) Total_Performance_Records FROM campaign_daily_performance;
--Results:10,950 daily campaign performance records
--How many customer touchpoint records are available?
SELECT COUNT(*) AS Total_Touchpoints FROM touchpoints;
--Results:14,924 customer touchpoint records
--How many individual  order-item records are available?
SELECT COUNT(*) AS Total_Order_Items FROM order_items;
--Results:9,258 order-item records
--How many unique product records are available?
SELECT COUNT(*) AS Total_Prdoucts FROM products;
--Results:10 product records
--How many customer churn snapshot records are available?
SELECT COUNT(*) AS Total_Churn_Records FROM customer_churn_snapshot;
--Results: 10,000 customer churn snapshot records
--CUSTOMER	OVERVIEW: DISTRIBUTION BY REGION

/*Q2How many customers belong to each regions?*/
SELECT region,COUNT(*) AS Total_Customers FROM customers GROUP BY region 
ORDER BY Total_Customers DESC;
--Results: North has the highest count (2,895)
--37 customers have an unknown region

/*Q3-Customer Distribution by Acquision Channel*/
--How many customers were acquired through each marketing channel?
SELECT acquisition_channel,COUNT(*) AS Total_Customer FROM Customers GROUP BY acquisition_channel
ORDER BY Total_Customer DESC;
--Results-Google Search has the highest customer count(2,597)
--Meta Ads ranks second with 2,173 customers
--Instagram Ads acquired 1,623 customers
--Organic Search acquired 1,557 customers
--Email acquired 1,252 customers
--Affliate has the lowest customer count(799)

/*Q4.Customer Distribution by Segment*/
--How many customers belong to each customer gender?
SELECT customer_segment,COUNT(*) AS Total_Customers FROM customers GROUP BY customer_segment 
ORDER BY Total_Customers DESC;
--Results-Regualar(4,726),Budget(3,784),Premium(1,490)
--Regualr customers form the largets customer segement

/*Q5:Customer Distribution by Acquisition Device*/
--How many customers were acquired through each device type?
SELECT acquisition_device,COUNT(*) AS Total_Customers FROM customers GROUP BY acquisition_device
ORDER BY Total_Customers DESC;
--Results-Mobile has the highest customer count(6,726)

/*Q6:Customer Signup Trend by Month*/ 
--How many customers signed up in each month?
SELECT YEAR(signup_date) AS Signup_Year,Month(signup_date) AS Signup_Month,COUNT(*) AS
Total_Customers FROM customers GROUP BY YEAR(signup_date),MONTH(signup_date) ORDER BY
Signup_Year,Signup_Month ;
--Results-December 2025 recorded the highest customer signups(888)
--September 2026 recorded the lowest customer signups(770)
--No consistent upward or downward trend is visible.

/*Q7:Customer Acquisition-Campaign Performance?*/
--How many customers were acquired through each marketing campaign?
SELECT * FROM dbo.campaigns;
SELECT c.campaign_id,c.campaign_name,c.channel,c.objective,COUNT(cu.customer_id) AS 
Total_Customers FROM campaigns c LEFT JOIN customers cu ON c.campaign_id=
cu.acquisition_campaign_id GROUP BY c.campaign_id,c.campaign_name,c.channel,c.objective
ORDER BY Total_Customers DESC;
--Results --Google Search acuiqred the highest number of customers(532).
--Campaign Performance Metrics
SELECT * FROM campaign_daily_performance

 /*Q8:Which campaigns have the highest conversion rate?*/
SELECT campaign_id,SUM(impressions) AS Total_impressions,SUM(clicks) AS Total_Clicks,
SUM(platform_reported_conversions) AS Total_Conversions,ROUND(SUM(platform_reported_conversions)* 100.0/
NULLIF(SUM(clicks),0),2) AS Conversion_Rate FROM campaign_daily_performance  GROUP BY campaign_id
ORDER BY Conversion_Rate DESC;
--Results-CMP020 has the highest conversion rate among the displayed campaigns 5.15%

/*Q9:What campaigns have the highest Click-Through Rate(CTR)?*/
--Idenyify which campaign are the most effective at turning ad impressions into clicks?
SELECT campaign_id,SUM(impressions) AS Total_impressions,SUM(clicks) AS Total_Clicks,CAST(SUM(clicks)*100.0/
NULLIF(SUM(impressions),0)AS DECIMAL(10,2) ) AS CTR_Percent FROM campaign_daily_performance GROUP BY campaign_id
ORDER BY CTR_Percent DESC;
--Results-CMP018	achieved the highest CTR at 8.01%

/*Q10:Campaign Cost Efficiency*/
--Which campaign have the lowest Cost PER Click(CPC)?
SELECT campaign_id,SUM(ad_spend_inr) AS Total_Ad_Spend,SUM(clicks) AS Total_Clicks ,CAST(SUM(ad_spend_inr)/
NULLIF(SUM(clicks),0) AS DECIMAL(10,2)) AS Cost_Per_Click FROM campaign_daily_performance GROUP BY
campaign_id ORDER BY Cost_Per_Click ASC;
--Results-CMP019 has the lowest displayed CPC of RS 0.38
--Customer Purchase Behaviour

/*Q11:How many orders each customer placed?*/
SELECT customer_id,COUNT(order_id) AS Total_Orders FROM orders GROUP BY customer_id ORDER BY Total_Orders DESC;
--Results CUST02971 placed the highest number of orders(9)
--One Time Customers vs Repeat Customers
--Q12:How many customers have placed only one order and how many have place muliple orders?
--Results- One-time-customer:2,953 customers(54.77%)
--Repeat customers:2,439 (45.23%)

/*Q12.Customer Cohort Analysis*/

--Step 1: Validate signup and order dates
SELECT TOP 10 * FROM customers;
SELECT TOP 10 * FROM orders;
SELECT COUNT(*) AS Total_Orders,SUM(CASE WHEN o.order_date<c.signup_date THEN 1 ELSE 0 END) AS Orders_Before_Signup,SUM(CASE
WHEN o.order_date>=c.signup_date THEN 1 ELSE 0 END) AS Orders_On_or_After_Sign_up FROM orders o INNER JOIN customers c ON 
o.customer_id=c.customer_id;
--Results-All 9,258 orders matched to customers have Order on or after their sign up
--Step2:Identify each customer's cohort month
SELECT customer_id,signup_date,DATEFROMPARTS(YEAR(signup_date),MONTH(signup_date),1) AS Cohort_Month FROM customers
ORDER BY signup_date;
--Step3:Identify each customer's order month
SELECT c.customer_id,DATEFROMPARTS(YEAR(c.signup_date),MONTH(c.signup_date),1) AS Cohort_Month,DATEFROMPARTS(YEAR(o.order_date),
MONTH(o.order_date),1) AS Order_Month FROM customers c INNER JOIN orders o ON c.customer_id=o.customer_id
ORDER BY Cohort_Month,Order_Month;
--Step 4:Calculate the Cohort index
SELECT c.customer_id,DATEFROMPARTS(YEAR(c.signup_date),MONTH(c.signup_date),1) AS Cohort_Month,DATEFROMPARTS(YEAR(o.order_date),
MONTH(o.order_date),1 ) AS Order_Month ,DATEDIFF(MONTH,c.signup_date,o.order_date) AS Cohort_Index FROM customers c
INNER JOIN orders o ON c.customer_id=o.customer_id ORDER BY Cohort_Month,Order_Month;
--Shows us how many months after joining a customer placed an order
--Step 5:Count active customers by cohort
WITH Customer_Cohort AS (SELECT c.customer_id,DATEFROMPARTS(YEAR(c.signup_date),MONTH(c.signup_date),1) AS Cohort_Month,
DATEFROMPARTS(YEAR(o.order_date),MONTH(o.order_date),1) AS Order_Month,DATEDIFF(MONTH,c.signup_date,o.order_date) AS Cohort_Index
FROM customers c INNER JOIN orders o ON c.customer_id=o.customer_id)
SELECT Cohort_Month,Cohort_Index,COUNT(DISTINCT customer_id) AS Active_Customers FROM Customer_Cohort group by Cohort_Month,
Cohort_Index ORDER BY Cohort_Month,Cohort_Index;
--Step 6: Calculate total cohort size
SELECT DATEFROMPARTS(YEAR(signup_date),MONTH(signup_date),1) AS Cohort_Month,COUNT(DISTINCT customer_id) AS Cohort_Size FROM
customers GROUP BY DATEFROMPARTS(YEAR(signup_date),MONTH(signup_date),1) ORDER BY Cohort_Month;
Step 7: Calculate retention Percentage
WITH ActiveCustomers AS ( SELECT DISTINCT c.customer_id,DATEFROMPARTS(YEAR(c.signup_date),MONTH(c.signup_date),1) AS Cohort_Month,
DATEDIFF(MONTH,DATEFROMPARTS(YEAR(c.signup_date),MONTH(c.signup_date),1),DATEFROMPARTS(YEAR(o.order_date),MONTH(o.order_date),1)) AS
Cohort_Index FROM customers c INNER JOIN orders o ON c.customer_id=o.customer_id),
Cohort_Size AS
(SELECT DATEFROMPARTS(YEAR(signup_date),MONTH(signup_date),1) AS Cohort_Month ,COUNT(DISTINCT customer_id) AS Cohort_Size From customers GROUP BY DATEFROMPARTS(YEAR(signup_date),MONTH(signup_date),1))
SELECT a.Cohort_Month,a.Cohort_Index,COUNT(DISTINCT a.customer_id) AS Active_Customers,s.Cohort_Size, CAST(COUNT(DISTINCT a.customer_id)*100.0/
NULLIF(s.Cohort_Size,0) AS DECIMAL(10,2)) AS Retention_Percentage FROM ActiveCustomers a INNER JOIN Cohort_Size s ON a.Cohort_Month=s.Cohort_Month GROUP BY a.Cohort_Month,a.Cohort_Index,s.Cohort_Size order by
a.Cohort_Month,a.Cohort_Index;

/*Q15-Churn analysis*/ 
--Step1:How many customer are classified as churned and what percenatge of customers have churned?
SELECT TOP 10 * FROM customer_churn_snapshot;
SELECT churn_status_90d,COUNT(*) AS Total_Customers FROM customer_churn_snapshot GROUP BY churn_status_90d ORDER BY 
Total_Customers DESC;
--Results-Active-3,007,At Risk/Inactive-2,146,No Purchase-4847
--Step 2:Calculate the percentage
SELECT churn_status_90d ,COUNT(*) AS Total_Customers,CAST(COUNT(*)*100.0/SUM(COUNT(*)) OVER() AS DECIMAL(10,2)) AS Customer_Percentage FROM
customer_churn_snapshot GROUP BY churn_status_90d ORDER BY Total_Customers DESC;
--Results:48.7% of customers are classified as No Purchase
--30.07-Active,21.46% -Risk/Inactive

/*Q15:Revenue Analysis-What is the total net revenue generated by the business?*/
SELECT SUM(net_revenue_inr) AS Toatl_Net_Revenue FROM orders;
--Resuts:Rs 1,46,54,386.87(1.47 crore)

/*Q16:Monthly revenue trend-How does net revenue change from month to month?*/
SELECT YEAR(order_date) AS Order_Year,Month(order_date) AS Order_Month,SUM(net_revenue_inr) AS Monthly_Revenue 
FROM orders GROUP BY YEAR(order_date),MONTH(order_date) ORDER BY Order_Year,Order_Month;
--Results:Overall ,the mothly revenue shows an upward trend.
--October recorded the highest revenue in the displayed period

/*Q17:Average Order Value(AOV)*/
--On Average ,how much revenue does business earn from each order?
SELECT CAST(SUM(net_revenue_inr)*1.0/NULLIF(COUNT(order_id),0) AS DECIMAL(10,2)) AS Average_Order_Value FROM orders;
--Results:AOV=Rs 1,582.89 

/*Q18.Revenue by customer segment*/
--Which customer segment contributes the highest net revenue?
SELECT c.customer_segment,SUM(o.net_revenue_inr) AS Total_Net_Revenue FROM customers c INNER JOIN orders o ON
c.customer_id=o.customer_id GROUP BY c.customer_segment ORDER BY Total_Net_Revenue DESC;
--Results:Regular customers contributed the highest net revenue:Rs 75,25,890.55



SELECT COUNT(*) AS Total_Rows ,COUNT(distinct customer_id) AS Unique_Customers FROM 
customer_churn_snapshot;
SELECT COUNT(*) AS Total_Rows,COUNT(campaign_id) AS Non_null_campaign_ids,COUNT(DISTINCT campaign_id) AS Unique_campaign_ids
FROM campaign_daily_performance;
SELECT date,campaign_id,COUNT(*) AS Duplicate_Count FROM campaign_daily_performance GROUP BY date, campaign_id HAVING COUNT(*)>1;
SELECT COUNT(*) AS Total_Rows,COUNT(date) AS Non_Null_Dates,COUNT(campaign_id) AS Non_null_campaign_ids FROM campaign_daily_performance;
EXEC sp_help 'campaigns';
EXEC sp_helpindex 'campaigns';
SELECT campaign_id,COUNT(*) AS Duplicate_Count FROM campaigns GROUP BY campaign_id HAVING COUNT(*) >1;
SELECT COUNT(*) AS Null_campaign_ids FROM campaigns WHERE campaign_id IS NULL;
ALTER TABLE campaigns ADD CONSTRAINT PK_campaigns PRIMARY KEY (campaign_id);
ALTER TABLE campaign_daily_performance ADD CONSTRAINT PK_campaign_daily_performance PRIMARY KEY (date,campaign_id); 
