# Customer Shopping Behavior Analysis

## 1. Project Overview

This project analyzes customer shopping behavior using transactional data from 3,900 purchases across various product categories.

The objective is to identify customer purchasing patterns, spending behavior, product preferences, customer segments, and subscription trends to generate actionable business insights.

The project follows an end-to-end data analytics workflow, starting with data cleaning and exploratory data analysis using Python, followed by SQL-based business analysis in PostgreSQL, and concluding with an interactive Power BI dashboard.

## 2. Tools & Technologies

- **Python:** Data cleaning, data manipulation, and exploratory data analysis.
- **Pandas:** Data preprocessing, missing value handling, and feature engineering.
- **PostgreSQL:** Database management and SQL-based business analysis.
- **SQL:** Data aggregation, filtering, grouping, and customer segmentation.
- **Power BI:** Interactive dashboard development and data visualization.
- **Jupyter Notebook:** Python development and analysis.

## 3. Dataset Overview

The dataset contains 3,900 customer purchase records and 18 columns.

### Key Features

| Category | Attributes |
|---|---|
| Customer Demographics | Age, Gender, Location, Subscription Status |
| Purchase Details | Item Purchased, Category, Purchase Amount, Season, Size, Color |
| Shopping Behavior | Discount Applied, Promo Code Used, Previous Purchases, Frequency of Purchases |
| Customer Feedback | Review Rating |
| Order Information | Shipping Type |

### Data Quality

- Total Records: 3,900
- Total Columns: 18
- Missing Values: 37 in the Review Rating column

## 4. Data Cleaning & Exploratory Data Analysis (Python)

Used Python and Pandas to prepare the dataset for analysis.

### Key Steps

- Imported the dataset using Pandas.
- Explored the dataset structure using `df.info()` and `df.describe()`.
- Identified missing values and handled 37 missing Review Rating values using median imputation based on product category.
- Standardized column names using snake_case for consistency and readability.
- Created an `age_group` column by grouping customers based on their ages.
- Created a `purchase_frequency_days` column to represent purchase frequency numerically.
- Examined the relationship between `discount_applied` and `promo_code_used` to identify redundant information.
- Removed the redundant `promo_code_used` column.
- Prepared the cleaned dataset for database integration.

## 5. Database Integration (PostgreSQL)

Connected Python to PostgreSQL using SQLAlchemy and imported the cleaned Pandas DataFrame into the database.

This enabled structured querying and further analysis of customer transactions using SQL.

## 6. Business Analysis Using SQL

Used SQL queries in PostgreSQL to investigate key business questions and uncover customer shopping patterns.

### Business Questions

1. **Revenue by Gender:** How does total revenue differ between male and female customers?
2. **High-Spending Discount Users:** Which customers used discounts but still spent above the average purchase amount?
3. **Top 5 Products by Rating:** Which products received the highest average customer ratings?
4. **Shipping Type Comparison:** How does average purchase amount differ between Standard and Express shipping?
5. **Subscribers vs. Non-Subscribers:** How do average spending and total revenue compare between subscribed and non-subscribed customers?
6. **Discount-Dependent Products:** Which five products have the highest percentage of discounted purchases?
7. **Customer Segmentation:** How can customers be classified into New, Returning, and Loyal segments based on previous purchases?
8. **Top 3 Products per Category:** Which three products are most purchased within each product category?
9. **Repeat Buyers and Subscriptions:** Are customers with more than five previous purchases more likely to subscribe?
10. **Revenue by Age Group:** Which customer age groups contribute the most revenue?

## 7. Power BI Dashboard

Developed an interactive Power BI dashboard to visualize customer shopping behavior and communicate key analytical findings.

The dashboard presents insights into:

- Customer demographics and purchasing behavior.
- Revenue distribution across customer segments.
- Subscription status and spending patterns.
- Product category and purchasing preferences.
- Discount usage and customer purchasing frequency.
- Customer ratings and shipping preferences.

The dashboard enables users to explore the dataset and understand customer behavior through interactive visualizations.

## 8. Business Recommendations

Based on the analysis, the following business recommendations were identified:

- **Boost Subscriptions:** Promote exclusive benefits and incentives to encourage customers to subscribe.
- **Customer Loyalty Programs:** Reward repeat customers to encourage long-term engagement and move them into the Loyal segment.
- **Review Discount Policies:** Evaluate discount strategies to balance increased sales with profitability.
- **Product Positioning:** Highlight highly rated and frequently purchased products in marketing campaigns.
- **Targeted Marketing:** Focus marketing efforts on high-revenue customer age groups and relevant shipping preferences.

## 9. Project Files

The repository contains the following project files:

- `README.md` – Project documentation.
- `customer_shopping_behavior.csv` – Original customer shopping dataset.
- `Customer_shopping_behavior_analysis.ipynb` – Python notebook containing data cleaning, preprocessing, and exploratory analysis.
- `project1.sql` – SQL queries used for business analysis.
- `Project1.pbix` – Power BI dashboard file.
- `Customer_behavior.docx` – Description of SQL queries with its results.
- `customer_behavior.png` – Snapshot of the dashboard.

## 10. Skills Demonstrated

- Python Programming
- Data Cleaning and Preprocessing
- Exploratory Data Analysis (EDA)
- Pandas and NumPy
- Missing Value Imputation
- Feature Engineering
- SQL Querying and Aggregation
- PostgreSQL Database Management
- Python–PostgreSQL Integration
- Customer Segmentation
- Business Analysis
- Power BI Dashboard Development
- Data Visualization
- Business Recommendations

---

**Project Type:** End-to-End Data Analytics Project  
**Dataset Size:** 3,900 Records  
**Tools:** Python, Pandas, SQL, PostgreSQL, Power BI
