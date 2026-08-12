# Retail Revenue & Customer Intelligence

## Project Overview

This is an end-to-end Data Analyst portfolio project built using retail
transaction data.

The project analyzes revenue trends, customer behavior, product
performance, geographic patterns, and shipping operations to identify
business opportunities and actionable insights.

The analysis follows a complete data workflow:

Raw Data → Python Data Cleaning → MySQL → SQL Analysis → Python EDA → Power BI

## Business Questions

The analysis was designed to answer the following business questions:

1. How has revenue changed over time, and are there clear growth or seasonal patterns?
2. Which customers contribute the most revenue?
3. How concentrated is revenue among high-value customers?
4. Which product categories and sub-categories generate the most revenue?
5. Which products are the strongest revenue contributors?
6. Which regions, states, and cities generate the most revenue?
7. How does shipping duration vary across shipping modes and regions?
8. Are there meaningful operational differences between geographic regions?

## Tools & Technologies

- **Python** — Data cleaning, transformation, exploratory data analysis, and visualization
- **Pandas & NumPy** — Data manipulation and analysis
- **Matplotlib** — Data visualization
- **SQL / MySQL** — Data querying, aggregation, customer analysis, product analysis, and operational analysis
- **Power BI** — Interactive dashboards and business intelligence
- **Excel** — Initial data inspection and validation
- **Git & GitHub** — Version control and project documentation

## Dataset & Data Preparation

The dataset contains 9,800 retail transaction records covering orders
from 2015 to 2018.

The dataset includes information about:

- Orders and customers
- Products and product categories
- Order and shipping dates
- Shipping modes
- Customer segments
- Geographic information
- Sales

### Data Preparation

The raw dataset was audited and prepared using Python before analysis.

The preparation process included:

- Checking dataset structure and data types
- Checking for duplicate records
- Identifying missing values
- Converting order and shipping dates to datetime format
- Creating shipping duration in days
- Creating year, month, quarter, and weekday fields
- Validating the cleaned dataset before loading it into MySQL

The cleaned dataset was then loaded into MySQL for structured SQL analysis.

## SQL Analysis

The cleaned dataset was loaded into MySQL and analyzed using structured
SQL queries.

The analysis includes:

- Revenue and order-level KPI analysis
- Year-over-year revenue growth
- Monthly and seasonal revenue analysis
- Customer revenue and repeat-customer analysis
- Top 10% customer revenue concentration
- Category and sub-category performance
- Top-performing products
- Regional, state, and city analysis
- Shipping performance by shipping mode
- Shipping performance by geographic region

Advanced SQL techniques used include:

- `GROUP BY` and aggregations
- `CASE` statements
- `CTE`s
- `JOIN`s
- Window functions
- `LAG()`
- `ROW_NUMBER()`
- `COUNT(DISTINCT ...)`
- Date-based analysis
  
  ## Python Exploratory Data Analysis

Python was used to perform exploratory data analysis and validate the
patterns identified through SQL.

The analysis included:

- Annual revenue trend analysis
- Monthly seasonality analysis
- Category and sub-category analysis
- Top customer analysis
- One-time vs repeat customer analysis
- Customer revenue concentration
- Regional, state, and city analysis
- Region vs category analysis
- Shipping performance analysis
- Sales outlier analysis
- KPI validation

Libraries used:

- Pandas
- NumPy
- Matplotlib
  
  ## Power BI Dashboard

An interactive 3-page Power BI dashboard was created to present the
analysis from an executive and business perspective.

### Page 1 — Executive Overview

- Total Revenue
- Total Orders
- Total Customers
- Total Products
- Average Order Value
- Annual Revenue Trend
- Monthly Revenue Trend
- Revenue by Category
- Revenue by Region
- Year and Region slicers

### Page 2 — Customer & Product Intelligence

- Revenue contribution from the top 10% of customers
- Top customers by revenue
- One-time vs repeat customers
- Revenue mix by category
- Revenue by sub-category

### Page 3 — Geography & Operations

- Revenue by region
- Top states by revenue
- Geographic revenue map
- Average shipping time by shipping mode
- Average shipping time by region
- Region × shipping mode analysis
  
  ## Key Findings

### Revenue Growth

- Revenue declined by 4.26% in 2016 compared with 2015.
- Revenue rebounded strongly in 2017, growing by 30.64%.
- Revenue grew another 20.30% in 2018 and reached approximately $722K.

### Customer Intelligence

- The top 10% of customers contributed 30.90% of total revenue.
- This indicates meaningful revenue concentration among high-value customers.

### Product Performance

- Technology was the highest-revenue category, contributing 36.59% of total revenue.
- Furniture and Office Supplies contributed 32.22% and 31.19%, showing a relatively balanced revenue mix.
- Phones was the highest-revenue sub-category at approximately $327.8K.
- Chairs ranked second at approximately $322.8K.
- Fasteners generated the lowest sub-category revenue at approximately $3.0K.

### Geographic Performance

- The West was the highest-revenue region at approximately $710.2K.
- California was the highest-revenue state at approximately $446.3K.
- New York City was the highest-revenue city at approximately $252.5K.
- The South had the highest average sale among the four regions.

### Shipping & Operations

- Standard Class was the most frequently used shipping mode with 2,945 orders.
- Standard Class had an average order-to-shipment time of approximately 5.01 days.
- Average shipping duration was relatively consistent across regions, ranging from approximately 3.91 to 4.07 days.
- Shipping mode showed a stronger relationship with shipping duration than geographic region.
  
  ## Business Recommendations

1. **Prioritize High-Value Customer Retention**  
   Since the top 10% of customers contribute 30.90% of total revenue,
   retention strategies should prioritize high-value customers.

2. **Build on High-Performing Products**  
   Technology is the leading category, while Phones and Chairs are the
   strongest sub-categories. Related products and cross-selling
   opportunities could be explored.

3. **Investigate Low-Revenue Sub-Categories**  
   Fasteners generate the lowest revenue among the sub-categories.
   Further analysis should determine whether this is due to low demand,
   limited product availability, or a smaller customer base.

4. **Focus on High-Performing Markets**  
   The West is the highest-revenue region and California is the
   highest-revenue state. These markets could be examined for additional
   customer retention and growth opportunities.

5. **Review Shipping Strategy**  
   Standard Class is the most frequently used shipping mode and has the
   longest average order-to-shipment time. Since regional differences are
   relatively small, operational improvements should focus more on
   shipping-mode selection and fulfillment processes.


## Project Structure

```text
retail-revenue-customer-intelligence/
│
├── data/
│   ├── raw/
│   │   └── superstore.csv
│   └── processed/
│       └── superstore_clean.csv
│
├── notebooks/
│   └── 01_retail_eda.ipynb
│
├── powerbi/
│   └── retail_intelligence.pbix
│
├── python/
│   ├── 01_dataaudit.py
│   └── 02_load_myself.py
│
├── reports/
│   ├── final_insights.md
│   └── business_questions.md
│
├── screenshots/
│
├── sql/
│   ├── 01_revenue.sql
│   ├── 02_growth.sql
│   ├── 03_seasonality.sql
│   ├── 04_products.sql
│   ├── 05_customers.sql
│   ├── 06_geography.sql
│   └── 07_shipping.sql
│
└── README.md

## Dashboard Preview

### Executive Overview

![Executive Overview](screenshots/executive_overview.png)

### Customer & Product Intelligence

![Customer & Product Intelligence](screenshots/customer_product.png)

### Geography & Operations

![Geography & Operations](screenshots/geography_operation.png)
