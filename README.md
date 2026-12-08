# Digital-Marketing-Analytics

An End-to-End Data Analytics Project Using Python, SQL Server and Power BI

1. Project Overview

This project focuses on analysing digital marketing performance, customer acquisition, sales revenue and customer retention.

The objective is to transform raw marketing and customer data into meaningful business insights using Python, SQL Server and Power BI.

The project follows an end-to-end data analytics workflow, including data preparation, database management, SQL-based analysis, data modelling and interactive dashboard development.

2. Business Objectives

The project aims to answer the following business questions:

- Which acquisition channels bring in the most customers?
- How are customer signups changing over time?
- Which marketing campaigns generate higher click-through and conversion rates?
- How efficiently is advertising spend being utilised?
- Which customer segments contribute the most revenue?
- What proportion of customers make repeat purchases?
- What does the customer churn distribution reveal?
- How does purchase frequency vary across customers?

3. Tools and Technologies

Tool| Purpose
Python| Data cleaning and preparation
Pandas| Data manipulation and transformation
SQL Server| Database storage and SQL analysis
SQL| Data exploration, querying and business analysis
Power BI| Data modelling and interactive dashboards
DAX| Measures and calculated columns
Excel| Supporting data inspection and analysis

4. Dataset Description

The project uses a relational dataset containing customer, marketing campaign, advertising performance, order and customer retention information.

The database contains eight tables:

Table| Description
customers| Customer information and acquisition details
campaigns| Marketing campaign information
campaign_daily_performance| Daily campaign metrics, clicks, impressions, conversions and advertising spend
orders| Customer order and revenue information
order_items| Individual items associated with orders
products| Product information
touchpoints| Customer marketing touchpoint information
customer_churn_snapshot| Customer purchase activity and churn classification

Database: "DigitalMarketAnalytics"

Dataset source: [Add the original dataset source or describe how the dataset was generated].

5. Data Cleaning and Preparation – Python

Python and Pandas were used to prepare and inspect the data before analysis.

The preparation process included:

- Inspecting dataset structure and data types.
- Checking missing values.
- Identifying duplicate records.
- Validating customer and campaign identifiers.
- Reviewing relationships between datasets.
- Preparing data for SQL Server analysis.

Missing Campaign Attribution

During data preparation, 1,794 out of 10,000 customers were found to have missing campaign IDs.

These records were preserved rather than assigning unsupported campaign identifiers.

A calculated column named "Campaign Display" was subsequently created in Power BI to display these records as Unattributed.

This allows campaign-level reporting while maintaining transparency about missing attribution information.

6. SQL Analysis – SQL Server

SQL Server was used to perform business-oriented analysis across customer, campaign, order and retention data.

A total of 18 analytical exercises were completed.

Customer Analysis

- Customer distribution by region.
- Customer distribution by acquisition channel.
- Customer distribution by segment.
- Customer distribution by acquisition device.
- Monthly customer signup trends.
- Customer acquisition by campaign.

Marketing Campaign Analysis

- Campaign-level click-through rate (CTR).
- Campaign-level conversion rate.
- Cost per click (CPC).
- Campaign performance comparisons.

Sales Analysis

- Orders per customer.
- One-time versus repeat customers.
- Total net revenue.
- Monthly revenue trends.
- Average order value (AOV).
- Revenue by customer segment.

Customer Retention Analysis

- Customer churn distribution.
- Customer purchase frequency.
- Cohort retention analysis.
- Repeat purchasing behaviour.

SQL concepts used include:

- SELECT, WHERE and ORDER BY
- GROUP BY and HAVING
- Aggregate functions
- JOINs
- Common Table Expressions (CTEs)
- Subqueries
- Window functions
- Date functions
- Conditional logic

7. Power BI Dashboard

An interactive Power BI report was developed with three analytical pages.

Page 1 – Marketing Overview

Provides a consolidated view of customer acquisition, order activity and revenue performance.

Key metrics:

- Total Customers
- Total Orders
- Net Revenue
- Average Order Value

Visualisations:

- Customers by Acquisition Channel
- Monthly Customer Acquisition Trend
- Monthly Revenue Trend
- Revenue by Customer Segment

Filters: Acquisition Channel and Year.

Page 2 – Customer Acquisition

Focuses on marketing campaign performance and acquisition efficiency.

Key metrics:

- Total Campaigns
- Total Advertising Spend
- Total Clicks
- Average Click-Through Rate

Visualisations:

- Customers Acquired by Campaign
- Click-Through Rate by Campaign
- Conversion Rate by Campaign
- Cost Per Click by Campaign

Filters: Campaign and Acquisition Channel.

Page 3 – Customer Retention

Examines customer purchasing patterns and churn behaviour.

Key metrics:

- Total Customers
- Repeat Customers
- One-Time Customers
- At-Risk Customers

Visualisations:

- Customer Churn Status
- Customer Status by Acquisition Channel
- Repeat vs One-Time Customers
- Customer Purchase Frequency

Filters: Acquisition Channel and Customer Segment.

8. Key Business Insights

The following findings were identified from the analysis:

Customer Acquisition

- Google Search was the largest acquisition channel, with 2,597 customers.
- Meta Ads contributed 2,173 customers.
- Mobile was the dominant acquisition device, accounting for 6,726 customers.
- A total of 1,794 customers had missing campaign-level attribution.

Marketing Performance

- Campaign-level CTR and conversion rates varied across campaigns.
- Email acquisition campaigns recorded relatively low CPC compared with several paid advertising campaigns.
- Overall CPC was approximately ₹3.06.

Sales Performance

- Total net revenue was approximately ₹1.47 crore.
- Average order value was approximately ₹1,582.89.
- Regular customers contributed the highest net revenue, followed by Budget and Premium segments.

Customer Retention

- 2,439 customers were classified as repeat customers.
- 2,953 customers were classified as one-time customers.
- 4,847 customers were classified as having no purchase.
- 2,146 customers were classified as At Risk / Inactive.

Note: Net revenue represents revenue after discounts as defined in the dataset. It should not be interpreted as profit.

9. Business Recommendations

Based on the observed patterns, the following areas could be considered for further business investigation:

- Evaluate the performance and cost efficiency of different acquisition channels.
- Investigate the missing campaign-level attribution to improve marketing measurement.
- Examine customer segments with stronger repeat-purchase behaviour.
- Develop targeted retention initiatives for customers classified as At Risk / Inactive.
- Monitor campaign CTR, conversion rate and CPC together rather than evaluating campaigns using a single metric.
- Analyse monthly revenue trends to support marketing and sales planning.

These are analytical recommendations based on the observed data, not measured outcomes of implemented business actions.

10. Dashboard Screenshots

Marketing Overview

"Marketing Overview" (Dashboard_Screenshots/01_Marketing_Overview.png)

Customer Acquisition

"Customer Acquisition" (Dashboard_Screenshots/02_Customer_Acquisition.png)

Customer Retention

"Customer Retention" (Dashboard_Screenshots/03_Customer_Retention.png)

Data Model and Relationships

"Power BI Data Model" (Dashboard_Screenshots/04_PowerBI_Data_Model.png)

11. Project Structure

Digital-Marketing-Analytics/
│
├── README.md
│
├── Python/
│ └── Data_Cleaning.ipynb
│
├── SQL/
│ └── Marketing_Analysis.sql
│
├── PowerBI/
│ └── Digital_Marketing_Analytics.pbix
│
├── Dashboard_Screenshots/
│ ├── 01_Marketing_Overview.png
│ ├── 02_Customer_Acquisition.png
│ ├── 03_Customer_Retention.png
│ └── 04_PowerBI_Data_Model.png
│
├── Database/
│ └── Database_Schema_Notes.md
│
└── Dataset/
    └── README.md

Folder and file names may be adjusted to match the final uploaded repository.

12. Learning Outcomes

Through this project, I gained practical experience in:

- Cleaning and preparing datasets using Python.
- Working with relational databases in SQL Server.
- Writing SQL queries to answer business questions.
- Understanding customer acquisition and retention metrics.
- Creating relationships between tables.
- Developing DAX measures and calculated columns.
- Building interactive Power BI dashboards.
- Translating analytical findings into business recommendations.

13. Author

Surabhi Sharma

Data Analyst | Python | SQL | Power BI | Excel

- GitHub: https://github.com/Surbhilovesdata/Digital-Marketing-Analytics
- LinkedIn: https://www.linkedin.com/in/surabhi-sharma-40731525b

---

This project was developed as part of my practical learning and portfolio development in Data Analytics.

