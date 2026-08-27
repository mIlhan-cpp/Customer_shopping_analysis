# Customer Shopping Behavior Analysis

## 📊 Project Overview

This project analyzes customer shopping behavior using transactional data from **3,900 purchases** across multiple product categories. The objective is to uncover insights into spending patterns, customer segments, product preferences, discount behavior, and subscription behavior to support business decisions.

## 🗂️ Dataset

- **Rows:** 3,900
- **Columns:** 18
- **Missing data:** 37 values in `Review Rating`

### Key Features

**Customer demographics**
- Age
- Gender
- Location
- Subscription Status

**Purchase details**
- Item Purchased
- Category
- Purchase Amount
- Season
- Size
- Color

**Shopping behavior**
- Discount Applied
- Promo Code Used
- Previous Purchases
- Frequency of Purchases
- Review Rating
- Shipping Type

## 🔧 Data Preparation — Python

The data preparation workflow included:

1. Loaded the dataset using **pandas**.
2. Used `df.info()` and `.describe()` for initial exploration.
3. Checked for missing values.
4. Imputed missing `Review Rating` values using the **median rating of each product category**.
5. Standardized column names to **snake_case**.
6. Created an `age_group` feature by binning customer ages.
7. Created `purchase_frequency_days` from purchase data.
8. Checked whether `discount_applied` and `promo_code_used` were redundant and dropped `promo_code_used`.
9. Connected Python to **PostgreSQL** and loaded the cleaned DataFrame for SQL analysis.

## 🐘 SQL Analysis — PostgreSQL

The SQL analysis answered the following business questions:

- Revenue by gender
- High-spending customers who used discounts
- Top 5 products by average rating
- Standard vs. Express shipping spend
- Subscribers vs. non-subscribers
- Products with the highest percentage of discounted purchases
- Customer segmentation into New, Returning, and Loyal
- Top 3 products within each category
- Relationship between repeat buyers and subscriptions
- Revenue contribution by age group

## 📌 Selected Insights

### Revenue by Gender

| Gender | Revenue |
|---|---:|
| Female | 75,191 |
| Male | 157,890 |

### Top 5 Products by Rating

| Product | Average Rating |
|---|---:|
| Gloves | 3.86 |
| Sandals | 3.84 |
| Boots | 3.82 |
| Hat | 3.80 |
| Skirt | 3.78 |

### Shipping Type

| Shipping Type | Average Purchase |
|---|---:|
| Standard | 58.46 |
| Express | 60.48 |

### Customer Segmentation

| Segment | Customers |
|---|---:|
| Loyal | 3,116 |
| Returning | 701 |
| New | 83 |

### Revenue by Age Group

| Age Group | Total Revenue |
|---|---:|
| Young Adult | 62,143 |
| Middle-aged | 59,197 |
| Adult | 55,978 |
| Senior | 55,763 |

## 📈 Power BI Dashboard

An interactive Power BI dashboard was created to visualize customer behavior and business performance.

The dashboard includes:

- Total customers
- Average purchase amount
- Average review rating
- Subscription-status distribution
- Revenue by category
- Sales by category
- Revenue by age group
- Sales by age group
- Filters for subscription status, gender, category, and shipping type

## 💡 Business Recommendations

1. **Boost subscriptions** — Promote exclusive benefits for subscribers.
2. **Build customer loyalty** — Reward repeat buyers and encourage movement into the Loyal segment.
3. **Review discount policy** — Balance sales growth with margin control.
4. **Improve product positioning** — Highlight top-rated and best-selling products in campaigns.
5. **Use targeted marketing** — Focus efforts on high-revenue age groups and Express-shipping users.

## 🛠️ Tech Stack

- **Python**
- **Pandas**
- **PostgreSQL**
- **SQL**
- **Power BI**

## 🔄 Project Workflow

```text
Raw Data
   ↓
Python / Pandas
   ↓
Data Cleaning & Feature Engineering
   ↓
PostgreSQL
   ↓
SQL Business Analysis
   ↓
Power BI Dashboard
   ↓
Business Recommendations
```

## 📁 Suggested Repository Structure

```text
customer-shopping-behavior/
│
├── data/
│   └── customer_shopping_behavior.csv
│
├── python/
│   └── data_cleaning.py
│
├── sql/
│   └── business_analysis.sql
│
├── powerbi/
│   └── customer_behavior_dashboard.pbix
│
├── Customer_Shopping_Behavior_Analysis.pdf
└── README.md
```

## 🎯 Project Goal

The project demonstrates an end-to-end analytics workflow: **data cleaning → feature engineering → database integration → SQL analysis → visualization → business recommendations**.
