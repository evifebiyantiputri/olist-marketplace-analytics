**BEYOND SALES: ANALYZING DELIVERY PERFORMANCE ACROSS DIFFERENT DIMENTIONS OF THE OLIST MARKETPLACE**

# **PROJECT OVERVIEW**

In e-commerce, the customer experience does not stop when an order is placed. The shipping and delivery process is an equally important part of the purchasing journey, as customers depend on sellers and logistics providers to get their orders delivered on schedule.

Delivery performance can influence customer satisfaction, as delays may affect customers' overall shopping experience and perceptions of service reliability. However, delivery performance is not determined by a single factor. It may vary across product categories, sellers, and customer's location.

Understanding these variations is important for identifying potential operational challenges and finding room for improvement. Therefore, analyzing delivery performance from multiple perspectives gives businesses clearer insights into what causes delays and shows where operations need to be strengthened.

# **MAIN BUSINESS QUESTION**
What can an analysis of delivery performance across different operational dimensions reveal about the Olist Marketplace?

# **RESEARCH QUESTIONS**
This project addresses the main business question through five research questions:
1. How does the Olist Marketplace perform in terms of delivery reliability and timeliness?
2. How does delivery performance relate to customer satisfaction in the Olist Marketplace?
3. How does delivery performance vary across different product categories in the Olist Marketplace?
4. How does delivery performance vary across different sellers in the Olist Marketplace?
5. How does delivery performance vary across different customer locations in the Olist Marketplace?

# **DATASET**
## Dataset

This project uses the [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), a public dataset containing information about e-commerce transactions on the Olist Marketplace in Brazil.

The dataset consists of multiple interconnected tables covering customer information, orders, order items, products, sellers, payments, reviews, and geolocation.

The analysis focuses on delivered orders from September 2016 to August 2018 to evaluate delivery performance across different operational dimensions.

**Key datasets used:**

- `orders_dataset` – Order details and delivery timestamps.
- `order_items_dataset` – Products and sellers associated with each order.
- `products_dataset` – Product information and categories.
- `product_category_name_translation` – English translations of product categories.
- `order_reviews_dataset` – Customer review scores.
- `customers_dataset` – Customer information and location.

**Note:** Additional datasets were available in the original source, but only the datasets relevant to the research questions were included in the analysis.

## **TOOLS AND TECHNOLONGIES**

The following tools and technologies were used throughout the project:

- **Excel** - Data aggregation and create interactive dashboard
- **SQL (SQLITE)** - Data extraction, data cleaning, data validation, table joining, and aggregation.
- **Python** - Exploratory data analysis, statistical analysis, and data visualization.
- **Power BI** - Create interactive dashboard
- **Pandas** - Data manipulation and analysis.
- **Matplotlib** - Data visualization.
- **SciPy** - Statistical hypothesis testing and analysis.
- **Jupyter Notebook** - Interactive Python analysis environment.
- **Git & GitHub** - Version control and project documentation.

# **KEY FINDINGS**
## 1. Overall Delivery Performance
- Out of 96,470 delivered orders, 91.89% were delivered on time, while 8.11% experienced delays.
- Late deliveries took an average of 9.55 days beyond the estimated delivery date.
- Delivery performance fluctuated over time, with the highest late delivery rate recorded in March 2018 at 21.36%.

## 2. Delivery Performance & Customer Satisfaction
- On-time orders received a higher average review score of 4.30, compared to 2.57 for late orders.
- Approximately 53.99% of late deliveries received low review scores (1–2), while 82.93% of on-time deliveries received high review scores (4–5).
- Statistical testing confirmed a significant difference in customer review scores between the two delivery groups, with a large effect size.

## 3. Delivery Performance Across Product Categories
- Late delivery rates varied across 73 product categories, ranging from 0% to 16.67%.
- The `home_comfort_2` category recorded the highest late delivery rate (16.67%), although it had a relatively small order volume.
- A moderate positive correlation was found between category order volume and late delivery rate (Spearman's ρ = 0.410).

## 4. Delivery Performance Across Sellers
- Delivery performance varied considerably among 2,970 sellers, with late delivery rates ranging from 0% to 100%.
- At least half of the sellers recorded no late deliveries, although some sellers experienced relatively high late delivery rates.
- Seller order volume showed a moderate positive correlation with late delivery rate (Spearman's ρ = 0.450).

## 5. Delivery Performance Across Customer Locations
- Orders were highly concentrated in São Paulo (SP), which accounted for approximately 42% of all delivered orders.
- Late delivery rates varied across 27 Brazilian states, ranging from 2.88% in Rondônia (RO) to 23.93% in Alagoas (AL).
- No statistically significant relationship was found between state order volume and late delivery rate (Spearman's ρ = 0.012, p = 0.952).

# **BUSINESS RECOMMENDATIONS**
Based on these findings, several recommendations can be proposed:

1. **Strengthen delivery reliability and reduce exceptionally long delays.** Olist should investigate recurring delivery issues, focusing specifically on delivery with unusually long delays, and work with relevant sellers and logistics partners to improve delivery performance.

2. **Prioritize customer experience when addressing delivery issues.** Given that late deliveries are associated with lower customer review scores, Olist should identify orders at risk of delays, provide timely customer notifications, and appropriate support.

3. **Monitor delivery performance across different operational dimensions.** Olist should regularly monitoring delivery metrics across product categories, sellers, and customer states to identify areas with consistently high late delivery rates and investigate potential operational challenges.

4. **Evaluate delivery performance using both late delivery volume and late delivery rate.** Olist should consider both metrics when prioritizing operational improvements. Late delivery rates help identify areas with a high proportion of delayed orders, while late delivery volumes highlight areas contributing the largest numbers of delays. Combining these metrics leads to more balanced and informed data-driven decisions.

# **REPOSITORY STRUCTURE**
## Repository Structure

```text
olist-marketplace-analytics/
│
├── dashboard/
│   ├── excel_dashboard.xlsx
│   └── power_bi_dashboard.pbix
|
├── notebooks/
│   ├── RQ1.ipynb
│   ├── RQ2.ipynb
│   ├── RQ3.ipynb
│   ├── RQ4.ipynb
│   └── RQ5.ipynb
|
├── reports/
│   ├── figures/
│   └── analysis_report.md
|
├── sql/
│   ├── RQ1.sql
│   ├── RQ2.sql
│   ├── RQ3.sql
│   ├── RQ4.sql
│   └── RQ5.sql
│
└── README.md
```

**Folder descriptions:**
- `dashboard/` - Excel and Power BI interactive dashboards.
- `notebooks/` – Python notebooks containing exploratory data analysis, statistical analysis, and visualizations.
- `reports/` – Final project report documenting the analysis and findings.
- `sql/` – SQL queries for data preparation, quality assessment, and analysis.
- `README.md` – Overview and documentation of the project.