# Customer Segmentation Analysis | Python, SQL Server

## Project Overview

This project analyses customer purchasing behaviour using the Online Retail dataset. The objective is to identify valuable customers, understand purchasing patterns, measure customer retention and segment customers using the RFM (Recency, Frequency, Monetary) model.

The analysis combines Python for data cleaning and customer segmentation with Microsoft SQL Server for business analysis and querying.

## Business Objectives

- Identify high-value customers.
- Segment customers based on purchasing behaviour.
- Analyse customer spending and order frequency.
- Identify at-risk and lost customers.
- Measure repeat customer percentage.
- Analyse monthly revenue trends.
- Develop data-driven customer retention strategies.

## Tools & Technologies

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Jupyter Notebook
- Microsoft SQL Server
- SQL Server Management Studio (SSMS)

## Project Structure

```text
Project-05-Customer-Segmentation-Analysis/
│
├── Dataset/
│   ├── Online Retail.xlsx
│   ├── online_retail_cleaned.csv
│   ├── customer_rfm_segments.csv
│   └── customer_segment_summary.csv
│
├── Python/
│   ├── 01_Data_Understanding.ipynb
│   └── requirements.txt
│
├── SQL/
│   └── customer_analysis.sql
│
├── Visualizations/
│   └── customer_segments.png
│
├── Business-Insights/
│   └── Business-Insights.md
│
├── README.md
└── .gitignore
```

## Dataset Description

The project uses an Online Retail transactional dataset containing the following fields:

| Column | Description |
|---|---|
| InvoiceNo | Invoice number |
| StockCode | Product code |
| Description | Product description |
| Quantity | Quantity purchased |
| InvoiceDate | Transaction date |
| UnitPrice | Price per unit |
| CustomerID | Unique customer identifier |
| Country | Customer country |

Original dataset size: 541,909 records and 8 columns.

## Data Cleaning & Preparation

Data cleaning was performed using Python and Pandas.

Key steps:

1. Removed duplicate records.
2. Removed transactions without CustomerID.
3. Excluded cancelled invoices.
4. Removed transactions with non-positive quantities.
5. Removed transactions with non-positive unit prices.
6. Created a TotalPrice column.

**Revenue calculation:**

`TotalPrice = Quantity × UnitPrice`

The resulting dataset focuses on valid positive purchases for customer segmentation.

## Exploratory Data Analysis

The exploratory analysis included:

- Total transactions and unique customers.
- Product and country analysis.
- Top 10 customers by revenue.
- Top 10 products by revenue.
- Revenue distribution across countries.
- Customer purchasing patterns.

## RFM Analysis

RFM stands for:

| Metric | Meaning |
|---|---|
| Recency | Number of days since the customer's last purchase |
| Frequency | Number of unique orders placed |
| Monetary | Total amount spent by the customer |

Customers were scored from 1 to 5 for each metric.

- Recency: Higher scores represent more recent purchases.
- Frequency: Higher scores represent more orders.
- Monetary: Higher scores represent higher spending.

Customers were classified into six segments:

- Champions
- Loyal Customers
- Potential Loyalists
- At Risk
- Lost Customers
- New Customers

## SQL Analysis

SQL Server Management Studio was used to perform business analysis.

Key SQL concepts applied:

- SELECT, WHERE and ORDER BY
- GROUP BY and aggregate functions
- INNER JOIN
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- RANK() and DENSE_RANK()
- LAG()
- CASE WHEN
- Customer retention analysis

### Key Business Questions

1. Which customers generate the highest revenue?
2. Which customer segments contribute the most revenue?
3. How is revenue changing month over month?
4. How many customers make repeat purchases?
5. Which customers spend above the average?
6. What is the distribution of customers across segments?

## Key Business Insights

### 1. Revenue by Customer Segment

| Segment | Customers | Revenue | Revenue Share |
|---|---:|---:|---:|
| Champions | 942 | £5,737,952.11 | 64.56% |
| Loyal Customers | 708 | £1,352,156.57 | 15.21% |
| Potential Loyalists | 891 | £748,544.91 | 8.42% |
| Lost Customers | 1,074 | £523,803.28 | 5.89% |
| At Risk | 413 | £382,512.56 | 4.30% |
| New Customers | 310 | £142,239.44 | 1.60% |

Champions contribute 64.56% of total revenue, making them the most valuable customer segment.

### 2. Highest-Spending Customers

| Customer ID | Total Orders | Revenue |
|---|---:|---:|
| 14646 | 73 | £280,206.02 |
| 18102 | 60 | £259,657.30 |
| 17450 | 46 | £194,390.79 |

Customer 14646 is the highest-revenue customer in the analysis.

### 3. Customer Retention

- Total customers: 4,338
- Repeat customers: 2,845
- One-time customers: 1,493
- Repeat customer percentage: 65.58%

Approximately 65.58% of customers made more than one purchase.

### 4. Monthly Revenue Trends

- Highest monthly revenue: November 2011.
- November 2011 revenue: £1,156,205.61.
- November month-over-month growth: 11.64%.
- December 2011 revenue: £517,190.43.

The revenue pattern indicates substantial monthly variation and potential seasonality.

## Business Recommendations

1. **Retain Champions:** Introduce loyalty rewards, exclusive offers and personalised experiences.
2. **Re-engage At Risk Customers:** Use targeted email campaigns and incentives to encourage repeat purchases.
3. **Recover Lost Customers:** Develop win-back campaigns with relevant product recommendations.
4. **Convert Potential Loyalists:** Encourage customers with promising purchasing behaviour to buy more frequently.
5. **Improve Customer Retention:** Introduce post-purchase communication and personalised offers for one-time customers.
6. **Plan for Seasonality:** Prepare inventory and marketing campaigns around high-revenue periods.

## Project Outcome

This project demonstrates an end-to-end customer analytics workflow, from raw transaction data cleaning and exploratory analysis to RFM segmentation, SQL-based business analysis and actionable recommendations.

It showcases practical skills in Python, SQL Server, data manipulation, customer analytics and business intelligence.

## Skills Demonstrated

Python | SQL | Data Cleaning | Exploratory Data Analysis | RFM Analysis | Customer Segmentation | Data Visualization | Business Insights | Customer Retention Analysis

---

**Author:** Manav Thukral

**GitHub:** [thukralmanav5-star](https://github.com/thukralmanav5-star)
