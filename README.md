# Retail Customer Intelligence & Revenue Optimization

An end-to-end retail customer analytics project that transforms raw customer transaction data into actionable business insights using Python, SQL, and Power BI.

---

## 📌 Project Overview

This project analyzes retail customer transaction data to understand purchasing behavior, customer value, engagement patterns, revenue drivers, and opportunities for customer retention and revenue optimization.

The project follows an end-to-end analytics workflow:

**Data Cleaning → Feature Engineering → Exploratory Data Analysis → Customer Segmentation → SQL Analysis → Power BI Dashboard → Business Insights**

---

## 🎯 Business Objectives

The analysis focuses on:

- Understanding customer purchasing behavior
- Identifying high-value customer segments
- Analyzing product and category performance
- Evaluating discount and subscription behavior
- Understanding customer engagement
- Identifying customer retention opportunities
- Identifying upselling and re-engagement opportunities
- Analyzing revenue contribution across customer segments
- Supporting data-driven business decisions

---

## 🛠️ Tools & Technologies

- **Python**
- **Pandas**
- **NumPy**
- **Matplotlib**
- **Seaborn**
- **SQL**
- **SQLite**
- **Power BI**
- **DAX**
- **Google Colab**

---

## 📊 Dataset

The project uses retail customer transaction data containing information related to:

- Customer demographics
- Product categories
- Purchase amounts
- Previous purchases
- Purchase frequency
- Customer reviews
- Subscription status
- Discounts
- Promotional codes
- Shipping methods
- Payment methods
- Product information

The final cleaned dataset contains **3,900 customer records**.

---

# 🔧 Data Cleaning & Preparation

The raw dataset was inspected and prepared before analysis.

### Data Quality Checks

- Checked dataset dimensions
- Inspected column names and data types
- Checked missing values
- Checked duplicate records
- Examined numerical distributions
- Reviewed categorical values
- Validated numerical ranges

### Missing Value Treatment

Missing review ratings were handled using **median imputation**.

The median was selected because it is less sensitive to extreme values than the mean and provides a robust estimate for ordinal rating data.

### Data Standardization

Column names were converted into lowercase `snake_case` format to make the dataset easier to work with across Python, SQL, and Power BI.

---

# 🧮 Feature Engineering

Several analytical features were created to support customer segmentation.

### Age Groups

Customers were grouped into:

- 18–25
- 26–35
- 36–45
- 46–55
- 56–70

### Customer Spending Tiers

Customers were segmented into:

- Low Value
- Medium Value
- High Value

The spending tiers were created using purchase amount quantiles.

### Customer Engagement Score

A custom engagement score was created using:

- Previous purchase behavior
- Purchase frequency

The two normalized components were combined to create an overall engagement score.

Customers were then classified into:

- Low Engagement
- Medium Engagement
- High Engagement

### Customer Priority Segments

Additional business-oriented segments were created:

- At Risk - High Value
- Retention Opportunity
- Loyal High Value
- Upselling Opportunity
- Low Priority
- Growth Opportunity

---

# 📈 Exploratory Data Analysis

The Python analysis investigated several business questions.

### Revenue Analysis

- Revenue by product category
- Revenue by customer age group
- Revenue by spending tier
- Revenue contribution by spending tier

### Customer Analysis

- Customer distribution by engagement
- Customer distribution by spending tier
- Purchase frequency analysis
- Review rating distribution
- High-value customer profile

### Behavioral Analysis

- Engagement vs. purchase amount
- Discount vs. purchase amount
- Subscription status vs. purchase amount
- Spending and engagement combinations

---

# 🗄️ SQL Analysis

SQL was used to reproduce and extend important business analyses using an SQLite database.

The cleaned Pandas DataFrame was loaded into a SQL table named:

`customers`

### SQL analyses include:

1. Revenue by product category
2. Revenue by customer age group
3. Revenue by spending tier
4. Customer opportunities by spending tier and engagement segment

SQL was used to calculate:

- Customer counts
- Total revenue
- Average purchase amount
- Revenue by customer segment
- Engagement opportunities

---

# 📊 Power BI Dashboard

An interactive two-page Power BI dashboard was developed.

## Page 1 — Retail Customer Performance Dashboard

The executive dashboard provides an overview of business performance through:

- Total Customers
- Total Revenue
- Average Purchase Amount
- Revenue by Product Category
- Revenue by Customer Age Group
- Revenue by Customer Spending Tier
- Customer Distribution by Engagement Segment

### Key purpose

To provide a high-level view of customer and revenue performance.

---

## Page 2 — Customer Segmentation & Opportunity Analysis

The second dashboard provides deeper customer segmentation analysis.

It includes:

- Age Group × Spending Tier analysis
- Spending Tier × Engagement analysis
- Average Purchase Amount by Spending Tier & Engagement
- Customer Distribution by Engagement Level
- Customer Distribution by Spending Tier

### Interactive Filters

Users can filter the dashboard using:

- Engagement Segment
- Spending Tier
- Age Group

### Key purpose

To identify customer groups that can be targeted for retention, engagement, upselling, and re-engagement strategies.

---

# 🔍 Key Business Insights

The analysis produced several important findings.

### 1. Clothing is the leading revenue category

Clothing generates the highest revenue among the analyzed product categories, making it an important category for revenue optimization and cross-selling strategies.

### 2. High-value customers are an important revenue segment

High-value customers contribute the largest share of revenue and should be prioritized through retention and loyalty initiatives.

### 3. Customers aged 56–70 generate the highest revenue

The 56–70 age group contributes the highest total revenue among the analyzed age segments, suggesting an opportunity for targeted marketing and customer retention strategies.

### 4. Medium engagement is the largest customer segment

Medium Engagement represents the largest engagement segment, making it an important target for campaigns designed to increase customer engagement and retention.

### 5. High-value medium-engagement customers represent a major opportunity

A significant number of high-value customers fall into the medium-engagement segment. These customers already demonstrate strong spending behavior but have room for increased engagement.

### 6. High-value low-engagement customers require attention

High-value customers with low engagement can represent a potential retention risk and should be considered for personalized re-engagement campaigns.

### 7. Low-value high-engagement customers represent an upselling opportunity

Highly engaged customers with lower spending levels can potentially be targeted with cross-selling, product recommendations, and personalized offers.

### 8. Engagement alone does not determine purchase value

The analysis showed that average purchase amounts among different engagement groups are relatively similar. Therefore, engagement should not be interpreted as a direct cause of higher transaction value.

---

# 💡 Business Recommendations

Based on the analysis, the following strategies are recommended:

### Customer Retention

Prioritize high-value customers with personalized loyalty programs, exclusive benefits, and targeted communication.

### Re-engagement

Target high-value, low-engagement customers with personalized offers and re-engagement campaigns.

### Upselling

Target low-value, high-engagement customers with product recommendations, bundles, and cross-selling opportunities.

### Personalized Marketing

Use age group, spending tier, and engagement segment together to create more targeted customer campaigns.

### Category Optimization

Strengthen high-performing categories such as Clothing while exploring cross-selling opportunities with other categories.

### Customer Lifetime Value

Use customer segmentation to identify customers with potential for increased spending and long-term retention.

---

# 📁 Project Structure

```text
Retail-Customer-Intelligence/
│
├── data/
│   └── retail_customer_analysis_ready.xlsx
│
├── documentation/
│
├── powerbi/
│   └── Retail-Customer-Analytics-Dashboard.pbix
│
├── python/
│
├── screenshots/
│   ├── Retail Customer Performance Dashboard
│   └── Customer Segmentation & Opportunity Analysis
│
├── sql/
│
└── README.md