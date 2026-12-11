# 📊 DIGITAL MARKETING ANALYTICS

### End-to-End Data Analytics | Python · SQL Server · Power BI

**Exploring customer acquisition, campaign performance, revenue and retention through data.**



[![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://www.python.org/)
[![Pandas](https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white)](https://pandas.pydata.org/)
[![SQL Server](https://img.shields.io/badge/SQL_Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)](https://www.microsoft.com/en-us/sql-server)
[![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](https://powerbi.microsoft.com/)



[![View Dashboard](https://img.shields.io/badge/VIEW_DASHBOARD-View_Report-263B5E?style=for-the-badge&logo=powerbi&logoColor=white)](#-power-bi-dashboard)
[![Explore SQL](https://img.shields.io/badge/EXPLORE_SQL-Queries-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)](#-sql-analysis)
[![Project Workflow](https://img.shields.io/badge/PROJECT_WORKFLOW-Explore-287A72?style=for-the-badge)](#-project-workflow)




<img src="01_Marketing_Overview.png" alt="Marketing Overview dashboard preview" width="900">

<sub><b>POWER BI REPORT PREVIEW</b> · Add your final dashboard screenshot here</sub>


---

## 🧭 Navigate the Project

| | Section | What you'll find |
|:--:|---|---|
| 🎯 | [Project Overview](#-project-overview) | The purpose and scope of the analysis |
| 🔄 | [Project Workflow](#-project-workflow) | The end-to-end analytics process |
| 🗃️ | [Dataset & Database](#-dataset--database) | The eight relational tables |
| 🐍 | [Python Preparation](#-data-preparation--python) | Data inspection and cleaning |
| 🗄️ | [SQL Analysis](#-sql-analysis) | 18 analytical exercises |
| 📊 | [Power BI Dashboard](#-power-bi-dashboard) | Three report pages and screenshots |
| 💡 | [Findings & Recommendations](#-key-findings) | Reported results and business suggestions |
| 📁 | [Repository Structure](#-repository-structure) | How the project files are organised |
| 👩‍💻 | [Author](#-author) | Contact and profile links |

---

## 🎯 Project Overview

This project explores digital marketing performance, customer acquisition, sales revenue and customer retention.

The objective is to transform raw marketing and customer data into meaningful business insights using **Python, SQL Server and Power BI**.

The project follows an end-to-end analytics process: data preparation, relational database management, SQL-based business analysis, data modelling and interactive dashboard development.

### Business questions explored

- Which acquisition channels bring in the most customers?
- How are customer signups changing over time?
- Which marketing campaigns generate higher click-through and conversion rates?
- How efficiently is advertising spend being utilised?
- Which customer segments contribute the most revenue?
- What proportion of customers make repeat purchases?
- What does the customer churn distribution reveal?
- How does purchase frequency vary across customers?

## 🔄 Project Workflow

```mermaid
flowchart LR
    A[Raw Data] --> B[Python & Pandas]
    B --> C[SQL Server Database]
    C --> D[SQL Business Analysis]
    D --> E[Power BI Data Model]
    E --> F[Interactive Dashboard]
    F --> G[Business Insights]
    classDef source fill:#E8EEF8,stroke:#45628A,color:#172B4D
    classDef process fill:#E5F4F1,stroke:#287A72,color:#123F3A
    classDef output fill:#FFF3D8,stroke:#B17B18,color:#533A0A
    class A source
    class B,C,D,E process
    class F,G output
```

| Stage | Activities |
|---|---|
| **01 · Prepare** | Inspect data, check missing values and duplicates, validate identifiers |
| **02 · Store** | Organise relational tables in SQL Server |
| **03 · Analyse** | Query customer, campaign, sales and retention data |
| **04 · Model** | Create Power BI relationships, measures and calculated columns |
| **05 · Communicate** | Build report pages and interpret business findings |

## 🧰 Tools & Technologies

| Tool | Application in this project |
|---|---|
| **Python** | Data inspection, cleaning and preparation |
| **Pandas** | Data manipulation and transformation |
| **SQL Server** | Relational database storage and management |
| **SQL** | Data exploration and business analysis |
| **Power BI** | Data modelling and interactive reporting |
| **DAX** | Measures and calculated columns |
| **Excel** | Supporting data inspection and analysis |

## 🗃️ Dataset & Database

The project uses a relational dataset containing customer, marketing campaign, advertising performance, order and customer retention information.

**Database name:** `DigitalMarketAnalytics`

### Database tables

| Table | Description |
|---|---|
| `customers` | Customer information and acquisition details |
| `campaigns` | Marketing campaign information |
| `campaign_daily_performance` | Daily campaign metrics: clicks, impressions, conversions and advertising spend |
| `orders` | Customer order and revenue information |
| `order_items` | Individual items associated with orders |
| `products` | Product information |
| `touchpoints` | Customer marketing touchpoint information |
| `customer_churn_snapshot` | Customer purchase activity and churn classification |

**Dataset source:** `Dataset source: This project uses a synthetic dataset designed for a fictional Indian e-commerce business. The data was created to simulate realistic customer behaviour, marketing campaigns, campaign performance, sales transactions, and customer retention over a 12-month period (November 2025 – October 2026). It is organised into eight interconnected CSV files and was used for practising data validation, SQL analysis, and Power BI reporting. The dataset does not represent an actual company or real customer records.


## 🐍 Data Preparation · Python

Python and Pandas were used to inspect and prepare the data before analysis.

**Preparation activities**
- Inspected dataset structure and data types.
- Checked missing values.
- Identified duplicate records.
- Validated customer and campaign identifiers.
- Reviewed relationships between datasets.
- Prepared data for SQL Server analysis.

### Missing campaign attribution

During data preparation, **1,794 out of 10,000 customers** were found to have missing campaign IDs.

These records were preserved rather than assigning unsupported campaign identifiers. A calculated column named `Campaign Display` was subsequently created in Power BI to display these records as **Unattributed**.

This keeps missing campaign attribution visible rather than presenting unsupported campaign assignments.

## 🗄️ SQL Analysis

SQL Server was used to perform business-oriented analysis across customer, campaign, order and retention data.

### 18
**Analytical exercises completed**


### Customer analysis
- Customer distribution by region.
- Customer distribution by acquisition channel.
- Customer distribution by segment.
- Customer distribution by acquisition device.
- Monthly customer signup trends.
- Customer acquisition by campaign.

### Marketing campaign analysis
- Campaign-level click-through rate (CTR).
- Campaign-level conversion rate.
- Cost per click (CPC).
- Campaign performance comparisons.

### Sales analysis
- Orders per customer.
- One-time versus repeat customers.
- Total net revenue.
- Monthly revenue trends.
- Average order value (AOV).
- Revenue by customer segment.

### Customer retention analysis
- Customer churn distribution.
- Customer purchase frequency.
- Cohort retention analysis.
- Repeat purchasing behaviour.

**SQL concepts used**

`SELECT` · `WHERE` · `ORDER BY` · `GROUP BY` · `HAVING` · Aggregate functions · `JOINs` · CTEs · Subqueries · Window functions · Date functions · Conditional logic

[![Open SQL Script](https://img.shields.io/badge/OPEN_SQL_SCRIPT-View_File-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)](SQL/Marketing_Analysis.sql)

## 📊 Power BI Dashboard

The Power BI report contains three analytical pages covering marketing overview, customer acquisition and customer retention.

### 01 · Marketing Overview

A consolidated view of customer acquisition, order activity and revenue performance.

**KPIs:** Total Customers · Total Orders · Net Revenue · Average Order Value

**Visualisations**
- Customers by Acquisition Channel
- Monthly Customer Acquisition Trend
- Monthly Revenue Trend
- Revenue by Customer Segment

**Filters:** Acquisition Channel · Year

<p align="center">
  <img src="01_Marketing_Overview.png" alt="Marketing Overview dashboard" width="900">
  <br><sub><b>FIGURE 01</b> · Marketing Overview</sub>
</p>

### 02 · Customer Acquisition

Focuses on marketing campaign performance and acquisition efficiency.

**KPIs:** Total Campaigns · Total Advertising Spend · Total Clicks · Average Click-Through Rate

**Visualisations**
- Customers Acquired by Campaign
- Click-Through Rate by Campaign
- Conversion Rate by Campaign
- Cost Per Click by Campaign

**Filters:** Campaign · Acquisition Channel

<p align="center">
  <img src="02_Customer_Acquisition.png" alt="Customer Acquisition dashboard" width="900">
  <br><sub><b>FIGURE 02</b> · Customer Acquisition</sub>
</p>

### 03 · Customer Retention

Examines customer purchasing patterns and churn behaviour.

**KPIs:** Total Customers · Repeat Customers · One-Time Customers · At-Risk Customers

**Visualisations**
- Customer Churn Status
- Customer Status by Acquisition Channel
- Repeat vs One-Time Customers
- Customer Purchase Frequency

**Filters:** Acquisition Channel · Customer Segment

<p align="center">
  <img src="03_Customer_Retention.png" alt="Customer Retention dashboard" width="900">
  <br><sub><b>FIGURE 03</b> · Customer Retention</sub>
</p>

### Power BI Data Model

<p align="center">
  <img src="04_PowerBI_Data_Model.png" alt="Power BI data model and relationships" width="900">
  <br><sub><b>FIGURE 04</b> · Data Model & Relationships</sub>
</p>

> **Screenshot checklist:** Upload your four actual screenshots into `Dashboard_Screenshots/` and use the exact filenames shown in the image paths. Until then, GitHub may display broken-image placeholders.

## 💡 Key Findings

The following findings were reported from the project analysis. Verify them against the final SQL outputs and Power BI report before publishing.

### Customer acquisition

- **2,597 customers** were acquired through Google Search.
- **2,173 customers** were attributed to Meta Ads.
- **6,726 customers** used mobile devices.
- **1,794 customers** had missing campaign-level attribution.

### Marketing performance

- Campaign-level CTR and conversion rates varied across campaigns.
- Email acquisition campaigns recorded relatively low CPC compared with several paid advertising campaigns.
- Overall CPC was approximately **₹3.06**.

### Sales performance

- Total net revenue was approximately **₹1.47 crore**.
- Average order value was approximately **₹1,582.89**.
- Regular customers contributed the highest net revenue, followed by Budget and Premium segments.

### Customer retention

| Customer classification | Reported count |
|---|---:|
| Repeat customers | 2,439 |
| One-time customers | 2,953 |
| No purchase | 4,847 |
| At Risk / Inactive | 2,146 |

> ⚠️ **Validation required:** These reported counts add up to 12,385, which is greater than the stated 10,000 customers. Confirm whether categories overlap or use different definitions/denominators. Correct the figures before publishing.

**Revenue note:** Net revenue represents revenue after discounts as defined in the dataset. It should not be interpreted as profit.

## 💡 Business Recommendations

Based on the observed patterns, the following areas could be considered for further investigation:

1. Evaluate the performance and cost efficiency of different acquisition channels.
2. Investigate missing campaign-level attribution to improve marketing measurement.
3. Examine customer segments with stronger repeat-purchase behaviour.
4. Develop targeted retention initiatives for customers classified as At Risk / Inactive.
5. Monitor CTR, conversion rate and CPC together rather than evaluating campaigns using a single metric.
6. Analyse monthly revenue trends to support marketing and sales planning.

These are analytical recommendations based on the observed data, not measured outcomes of implemented business actions.

Further Analysis & Opportunities for Improvement

The current analysis provides an overview of customer acquisition, campaign performance, sales and customer retention. However, several areas could be explored further to support more informed marketing and business decisions.

1. Improve Marketing Attribution

- Investigate the 1,794 customer records with missing campaign IDs.
- Review campaign tracking practices and introduce consistent UTM parameters.
- Compare first-touch and last-touch attribution where sufficient touchpoint data is available.
- Improve the reliability of channel and campaign performance reporting.

Potential business benefit: Better attribution can help the business understand which marketing activities contribute to customer acquisition.

2. Evaluate Campaign Profitability and Efficiency

- Calculate Customer Acquisition Cost (CAC) by channel and campaign.
- Analyse Return on Ad Spend (ROAS), where campaign-linked revenue is available.
- Compare advertising expenditure with conversions and attributed revenue.
- Investigate campaigns with high clicks but relatively low conversions.

Potential business benefit: Marketing budget decisions can be based on conversion and revenue outcomes rather than clicks or CTR alone.

3. Explore Customer Retention and Lifetime Value

- Extend the existing cohort retention analysis.
- Calculate repeat-purchase rates across customer segments and acquisition channels.
- Estimate Customer Lifetime Value (CLV) using an appropriate observation period and clearly stated assumptions.
- Investigate purchase gaps and customers who may be becoming inactive.

Potential business benefit: This could help identify valuable customer groups and opportunities for targeted retention initiatives.

4. Investigate the Customer Conversion Funnel

- Examine the progression from marketing impressions to clicks, conversions and customer orders, where the data supports these stages.
- Identify stages with relatively high drop-off.
- Compare funnel performance across acquisition channels and campaigns.

Potential business benefit: Understanding conversion drop-offs could help prioritise improvements to campaign messaging and the customer journey.

5. Strengthen Reporting and Monitoring

- Develop a regular campaign performance monitoring process.
- Track CAC, ROAS, conversion rate, revenue and retention together.
- Monitor missing attribution and data-quality issues.
- Introduce consistent KPI definitions and reporting periods.

Potential business benefit: More reliable reporting can support ongoing performance evaluation and better-informed decisions.

Future Scope

These are proposed extensions to the current project, not analyses or business outcomes already completed. They would require additional validation, suitable data and clearly defined measurement methods.
## 📁 Repository Structure

```text
Digital-Marketing-Analytics/
│
├── README.md
│
├── Python/
│   └── Data_Cleaning.ipynb
│
├── SQL/
│   └── Marketing_Analysis.sql
│
├── PowerBI/
│   └── Digital_Marketing_Analytics.pbix
│
├── Dashboard_Screenshots/
│   ├── 01_Marketing_Overview.png
│   ├── 02_Customer_Acquisition.png
│   ├── 03_Customer_Retention.png
│   └── 04_PowerBI_Data_Model.png
│
├── Database/
│   └── Database_Schema_Notes.md
│
└── Dataset/
    └── README.md
```

*Adjust folder and file names to match the actual repository contents.*

## 🚀 How to Explore This Project

1. Read this README to understand the business questions and workflow.
2. Explore the Python notebook for data inspection and preparation.
3. Review the SQL folder for analytical queries.
4. View the Power BI screenshots above.
5. Open the `.pbix` file in Power BI Desktop to interact with the report, if it is included in the repository.

**Note:** If the dataset or Power BI file is not included in the public repository, explain how access can be requested or why the file is omitted.

## 🎓 Learning Outcomes

Through this project, I gained practical experience in:

- Cleaning and preparing datasets using Python.
- Working with relational databases in SQL Server.
- Writing SQL queries to answer business questions.
- Understanding customer acquisition and retention metrics.
- Creating relationships between tables.
- Developing DAX measures and calculated columns.
- Building interactive Power BI dashboards.
- Translating analytical findings into business recommendations.

## 👩‍💻 Author

**Surabhi Sharma**

*Aspiring Data Analyst · Python · SQL · Power BI · Excel*

[![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Surbhilovesdata)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/surabhi-sharma-40731525b)

---

**Thank you for exploring this project!**

