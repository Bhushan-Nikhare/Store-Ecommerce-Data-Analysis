# Store – E-commerce Data Analysis

## Project Overview

This project focuses on analyzing an e-commerce store's data using **MySQL and Microsoft Power BI** to identify business insights related to sales performance, customer behaviour, product performance, orders, and payments.

The project involves designing a relational database, performing SQL-based data validation and business analysis, and developing an interactive four-page Power BI dashboard.

## Tools & Technologies

- **MySQL:** Database creation, data manipulation, validation, and business analysis.
- **Microsoft Power BI:** Data visualization and interactive dashboards.
- **DAX:** Creating calculated measures and key performance indicators (KPIs).
- **Microsoft Excel:** Supporting data review and analysis.

## Database Structure

The project contains 8 relational tables:

| Table | Description |
|---|---|
| customers | Customer information |
| categories | Product categories |
| products | Product details |
| orders | Customer order information |
| order_items | Individual products within orders |
| payments | Payment information |
| reviews | Customer product ratings |
| inventory_log | Inventory movement records |

### Dataset Summary

| Table | Records |
|---|---:|
| Customers | 100 |
| Categories | 5 |
| Products | 30 |
| Orders | 250 |
| Order Items | 656 |
| Payments | 250 |
| Reviews | 150 |
| Inventory Log | 90 |
| **Total** | **1,531** |

## Power BI Dashboard

The dashboard contains four analytical pages.

### 1. Sales Overview

- Total Revenue
- Average Order Value
- Total Orders
- Total Customers
- Monthly Revenue Trend
- Revenue by Product Category
- Top 10 Products by Revenue

### 2. Customer Analysis

- Repeat Customers
- Repeat Customer Rate
- Average Customer Rating
- Top 10 Customers by Revenue
- Customer Distribution by City
- Customer Ratings Distribution

### 3. Product Analysis

- Total Products
- Total Quantity Sold
- Average Product Price
- Revenue by Product
- Quantity Sold by Category
- Inventory Movement by Type

### 4. Order & Payment Analysis

- Cancelled Orders
- Delivered Orders
- Pending Orders
- Processing Orders
- Shipped Orders
- Order Status Distribution
- Total Payment Amount
- Total Payments
- Completed Payment Amount
- Payment Status Distribution

## Key Business Metrics

| Metric | Result |
|---|---:|
| Total Revenue | ₹1.24M |
| Average Order Value | ₹5.59K |
| Total Orders | 250 |
| Total Customers | 100 |
| Repeat Customers | 74 |
| Repeat Customer Rate | 74% |
| Average Customer Rating | 3.83 / 5 |
| Total Products | 30 |
| Total Quantity Sold | Approximately 1K |
| Cancelled Orders | 24 |
| Delivered Orders | 171 |
| Completed Payment Amount | ₹1.16M |

*Note: These are the values observed in the Power BI dashboard. Revenue and payment metrics use different calculations and should not be treated as interchangeable.*

## SQL Analysis

SQL was used to perform:

- Database and table creation.
- Data insertion and manipulation.
- Duplicate record checks.
- Data consistency and validation checks.
- Foreign key reference validation.
- Sales and revenue analysis.
- Customer purchase analysis.
- Product and category performance analysis.
- Order and payment analysis.

## Project Folder Structure

```text
Store-Ecommerce-Data-Analysis/
│
├── SQL/
│   ├── 01_Database_Schema.sql
│   ├── 02_Insert_Data.sql
│   ├── 03_Data_Validation.sql
│   └── 04_Business_Analysis.sql
│
├── PowerBI/
│   └── Store_Ecommerce_Dashboard.pbix
│
├── Dashboard_Screenshots/
│   ├── 01_Sales_Overview.png
│   ├── 02_Customer_Analysis.png
│   ├── 03_Product_Analysis.png
│   └── 04_Order_Payment_Analysis.png
│
└── README.md
```

## How to Run the Project

### Step 1: Database Setup

1. Install MySQL Server and MySQL Workbench.
2. Open the SQL scripts from the SQL folder.
3. Execute the scripts in the appropriate order:
   - Database Schema
   - Insert Data
   - Data Validation
   - Business Analysis

### Step 2: Power BI Dashboard

1. Install Microsoft Power BI Desktop.
2. Open `Store_Ecommerce_Dashboard.pbix`.
3. Connect to the MySQL database if prompted.
4. Configure the database credentials.
5. Refresh the data to explore the dashboard.

## Project Objectives

- Develop practical SQL and database management skills.
- Analyze e-commerce sales and customer behaviour.
- Identify top-performing products and categories.
- Evaluate order and payment performance.
- Convert raw business data into meaningful insights.
- Build an interactive business intelligence dashboard.

## Skills Demonstrated

- SQL
- MySQL Database Management
- Data Cleaning and Validation
- Exploratory Data Analysis
- Data Modeling
- Power BI
- DAX Measures
- Data Visualization
- Business Analysis

## Author

**Bhushan Nikhare**

B.Tech – Computer Science and Engineering

This project was developed as part of my practical learning journey in Data Analytics.
