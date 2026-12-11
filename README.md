
surbhi sharma <ssurbhi462@gmail.com>
1:11 PM (1 minute ago)
to me

📊 Digital Marketing Analytics

An End-to-End Data Analytics Project Using Python, SQL Server and Power BI

""Python" (https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)" (https://www.python.org/)
""SQL Server" (https://img.shields.io/badge/SQL%20Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)" (https://www.microsoft.com/en-us/sql-server)
""Power BI" (https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)" (https://powerbi.microsoft.com/)
""Pandas" (https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white)" (https://pandas.pydata.org/)

An end-to-end analytics project exploring digital marketing performance, customer acquisition, sales revenue and customer retention. The project uses Python for data preparation, SQL Server for database management and business analysis, and Power BI for interactive data visualisation.

---

📌 Table of Contents

1. "Project Overview" (#-project-overview)
2. "Business Objectives" (#-business-objectives)
3. "Tools and Technologies" (#-tools-and-technologies)
4. "Dataset Description" (#-dataset-description)
5. "Data Cleaning and Preparation" (#-data-cleaning-and-preparation-python)
6. "SQL Analysis" (#-sql-analysis-sql-server)
7. "Power BI Dashboard" (#-power-bi-dashboard)
8. "Key Business Insights" (#-key-business-insights)
9. "Business Recommendations" (#-business-recommendations)
10. "Project Structure" (#-project-structure)
11. "Learning Outcomes" (#-learning-outcomes)
12. "Author" (#-author)

---

🎯 Project Overview

This project focuses on analysing digital marketing performance, customer acquisition, sales revenue and customer retention.

The objective is to transform raw marketing and customer data into meaningful business insights using Python, SQL Server and Power BI.

The project follows an end-to-end data analytics workflow, including:

- Data inspection and preparation using Python.
- Database storage and management using SQL Server.
- Business-oriented analysis using SQL queries.
- Data modelling and DAX calculations in Power BI.
- Interactive dashboard development and visualisation.

🎯 Business Objectives

The project aims to answer the following business questions:

- Which acquisition channels bring in the most customers?
- How are customer signups changing over time?
- Which marketing campaigns generate higher click-through and conversion rates?
- How efficiently is advertising spend being utilised?
- Which customer segments contribute the most revenue?
- What proportion of customers make repeat purchases?
- What does the customer churn distribution reveal?
- How does purchase frequency vary across customers?

🛠️ Tools and Technologies

Tool / Technology| Purpose
Python| Data cleaning and preparation
Pandas| Data manipulation and transformation
SQL Server| Database storage and SQL analysis
SQL| Data exploration, querying and business analysis
Power BI| Data modelling and interactive dashboards
DAX| Measures and calculated columns
Excel| Supporting data inspection and analysis

🗂️ Dataset Description

The project uses a relational dataset containing customer, marketing campaign, advertising performance, order and customer retention information.

The database contains eight tables:

Table| Description
"customers"| Customer information and acquisition details
"campaigns"| Marketing campaign information
"campaign_daily_performance"| Daily campaign metrics, clicks, impressions, conversions and advertising spend
"orders"| Customer order and revenue information
"order_items"| Individual items associated with orders
"products"| Product information
"touchpoints"| Customer marketing touchpoint information
"customer_churn_snapshot"| Customer purchase activity and churn classification

Database: "DigitalMarketAnalytics"

Dataset Source: [Add the original dataset source or describe how the dataset was generated.]

🐍 Data Cleaning and Preparation (Python)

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

🗄️ SQL Analysis (SQL Server)

SQL Server was used to perform business-oriented analysis across customer, campaign, order and retention data.

A total of 18 analytical exercises were completed.

1. Customer Analysis

- Customer distribution by region.
- Customer distribution by acquisition channel.
- Customer distribution by segment.
- Customer distribution by acquisition device.
- Monthly customer signup trends.
- Customer acquisition by campaign.

2. Marketing Campaign Analysis

- Campaign-level click-through rate (CTR).
- Campaign-level conversion rate.
- Cost per click (CPC).
- Campaign performance comparisons.

3. Sales Analysis

- Orders per customer.
- One-time versus repeat customers.
- Total net revenue.
- Monthly revenue trends.
- Average order value (AOV).
- Revenue by customer segment.

4. Customer Retention Analysis

- Customer churn distribution.
- Customer purchase frequency.
- Cohort retention analysis.
- Repeat purchasing behaviour.

SQL Concepts Used

- SELECT, WHERE and ORDER BY
- GROUP BY and HAVING
- Aggregate functions
- JOINs
- Common Table Expressions (CTEs)
- Subqueries
- Window functions
- Date functions
- Conditional logic

📊 Power BI Dashboard

An interactive Power BI report was developed with three analytical pages.

Page 1 — Marketing Overview

Provides a consolidated view of customer acquisition, order activity and revenue performance.

Key Performance Indicators (KPIs):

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

Page 2 — Customer Acquisition

Focuses on marketing campaign performance and acquisition efficiency.

Key Performance Indicators (KPIs):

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

Page 3 — Customer Retention

Examines customer purchasing patterns and churn behaviour.

Key Performance Indicators (KPIs):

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

Dashboard Preview

1. Marketing Overview

"Marketing Overview" (Dashboard_Screenshots/01_Marketing_Overview.png)

2. Customer Acquisition

"Customer Acquisition" (Dashboard_Screenshots/02_Customer_Acquisition.png)

3. Customer Retention

"Customer Retention" (Dashboard_Screenshots/03_Customer_Retention.png)

4. Power BI Data Model

"Power BI Data Model" (Dashboard_Screenshots/04_PowerBI_Data_Model.png)

«Note: Add the corresponding screenshot files to the "Dashboard_Screenshots" folder in this repository.»

💡 Key Business Insights

The following findings were identified from the analysis.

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

«Data validation note: The customer-status figures above need to be checked against the source data and the relevant Power BI measures before publication. Their reported total exceeds 10,000, so the categories may use different definitions or denominators.»

Revenue clarification: Net revenue represents revenue after discounts as defined in the dataset. It should not be interpreted as profit.

📈 Business Recommendations

Based on the observed patterns, the following areas could be considered for further business investigation:

- Evaluate the performance and cost efficiency of different acquisition channels.
- Investigate missing campaign-level attribution to improve marketing measurement.
- Examine customer segments with stronger repeat-purchase behaviour.
- Develop targeted retention initiatives for customers classified as At Risk / Inactive.
- Monitor campaign CTR, conversion rate and CPC together rather than evaluating campaigns using a single metric.
- Analyse monthly revenue trends to support marketing and sales planning.

These are analytical recommendations based on the observed data, not measured outcomes of implemented business actions.

📁 Project Structure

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

🎓 Learning Outcomes

Through this project, I gained practical experience in:

- Cleaning and preparing datasets using Python.
- Working with relational databases in SQL Server.
- Writing SQL queries to answer business questions.
- Understanding customer acquisition and retention metrics.
- Creating relationships between tables.
- Developing DAX measures and calculated columns.
- Building interactive Power BI dashboards.
- Translating analytical findings into business recommendations.

👩‍💻 Author

Surabhi Sharma

Data Analytics | Python | SQL | Power BI | Excel

- GitHub: "Add your GitHub profile URL" (https://github.com/)
- LinkedIn: "Add your LinkedIn profile URL" (https://www.linkedin.com/)

---

This project was developed as part of my practical learning and portfolio development in Data Analytics.
