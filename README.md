
**Superstore Sales, Profitability & Operations Analysis**
===

**(SQL + Python)**

 **Project Overview** :- 

- This project analyzes Global Superstore business data to understand sales performance, profitability, customer behavior, discount impact, returns, and operational efficiency using MySQL and Python.

- The goal of this project is to simulate how an Data Analyst works in a real business environment, where data resides in databases, analysis is done using SQL, and Python is used for further analysis, visualization.

🧑 **Role** :-

- Data Analyst (Project)
- MBA – Data Science Student

🛠️ **Tools & Technologies Used
Database & Querying**
---


- MySQL

- DB Gate (SQL client)

- Programming & Analysis

- Python

- pandas

- SQLAlchemy

- PyMySQL

- Visualization

- matplotlib

- Environment

- Jupyter Notebook

📁 **Dataset Information**
---


- Dataset Name: **Global Superstore**

- Source: **Kaggle**

- Time Period: 2011 – 2014

- Size: 50,000+ rows

- Data Type: **Retail transactional data**

**Data Includes**


- Orders & line items

- Customers & segments

- Products, categories & sub-categories

- Sales, profit, discount, quantity

- Shipping details

- Returned orders

🧠 **Problem Statement**
---

- The objective of this project is to analyze business performance and operational efficiency by answering questions such as:

- How are sales and profits trending over time?

- Which products, categories, and regions drive profitability?

- How do discounts impact margins?

- What is the business impact of returns?

- Are shipping delays affecting performance?

*This analysis is performed using SQL for core business logic and Python for extended analysis and visualization, reflecting a real-world analytics workflow.*

🗂️ **Database Design (Schema Overview)**
---

*The database was designed using a star-schema-like structure.*

**Tables:**

- customers → WHO is buying

- products → WHAT is being sold

- orders → WHAT happened (fact table, line-item level)

- returns → WHAT went wrong (exception table)

This structure avoids redundancy and supports efficient analysis.

🔎 **Analysis Workflow**
---
**Phase 1: SQL Analysis (MySQL)**

*All core analysis was first performed using SQL.*

1. Data Validation & Quality Checks :

- Row count validation

- Duplicate checks

- NULL value checks

- Orphan record checks

- Date and numeric sanity checks

2. Sales & Profit Analysis

- Total sales and profit

- Year-wise and month-wise trends

- Top and bottom products

- Category-level performance

- Profit margin analysis

3. Regional & Geographic Analysis

- Sales and profit by region

- State and city-level performance

- Loss-making regions

- Regional discount behavior

4. Customer & Segment Analysis

- Customer distribution by segment

- Order volume by segment

- Average order value (AOV)

- High-frequency but low-profit customers

- Repeat vs one-time customers

5. Discount & Profitability Analysis

- Discount levels vs profit

- Profit margin erosion due to discounting

- Category and sub-category discount impact

- High-discount, low-profit products

6. Returns Analysis

- Return counts and return rate

- Profit impact of returned orders

- Categories and regions with high returns

- Estimated profit loss due to returns

7. Shipping & Operations Analysis

- Shipping time calculation

- Shipping mode efficiency

- Late shipment analysis

- Profit impact of shipping delays

**Phase 2: Python Integration & Analysis**

*After completing SQL analysis:*

- Python was connected to MySQL using SQLAlchemy

- SQL queries were executed directly from Python

- Results were loaded into pandas DataFrames

- Additional analysis was performed:

- Year-over-Year (YoY) growth

- Month-over-Month (MoM) growth

- Profit margin calculations

- Ranking and segmentation logic

📊**Visualization & Storytelling**
---

Using Python and matplotlib, key insights were visualized:

- Year-wise sales and profit trends

- Monthly sales trend

- Category-wise sales and profit

- Profit margin comparison

- Discount vs profit relationship

📌**Key Insights**
---

- Some product categories generate high sales but low profit margins, indicating pricing or cost issues.

- Higher discounts often increase sales volume but significantly reduce overall profitability.

- Returned orders contribute to a noticeable loss in profit, especially in certain categories.

- A small set of customers place frequent orders but contribute negative profit.

- Shipping delays are more common in specific regions and shipping modes and can impact margins.

- Operational inefficiencies and discounting strategies have a stronger effect on profit than sales volume alone.

📁**Project Structure**
---

```
global-superstore-analysis/
│
├── sql/
│   ├── 01_data_validation.sql
│   ├── 02_sales_profit_analysis.sql
│   ├── 03_region_analysis.sql
│   ├── 04_customer_analysis.sql
│   ├── 05_discount_profit_analysis.sql
│   ├── 06_returns_analysis.sql
│   └── 07_shipping_operations_analysis.sql
│
├── python/
│   ├── 01_mysql_connection_test.ipynb
│   ├── 02_sales_analysis.ipynb
│   ├── 03_region_analysis.ipynb
│   ├── 04_customer_analysis.ipynb
│   └── 05_discount_returns_analysis.ipynb
│
├── visuals/
│   ├── sales_trend.png
│   ├── profit_by_category.png
│   └── discount_vs_profit.png
│
└── README.md
```

🚀 **Future Scope**
---

- Build an interactive Power BI dashboard

- Automate monthly reporting using Python

- Deeper customer lifetime value (CLV) analysis

- Predictive modeling for returns and profitability (optional)

📌**Conclusion**
---

This project demonstrates a complete end-to-end data analytics workflow, starting from database design and SQL analysis to Python-based insights and visualization. It reflects how entry-level Data Analysts work with real business data and focuses on clarity, correctness, and business relevance rather than complexity.




