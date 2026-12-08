# **1. Introduction**
## **1.1. Business Background**
In e-commerce, the customer experience does not stop when an order is placed. The shipping and delivery process is an equally important part of the purchasing journey, as customers depend on sellers and logistics providers to get their orders delivered on schedule.

Delivery performance can influence customer satisfaction, as delays may affect customers' overall shopping experience and perceptions of service reliability. However, delivery performance is not determined by a single factor. It may vary across product categories, sellers, and customer's location.

Understanding these variations is important for identifying potential operational challenges and finding room for improvement. Therefore, analyzing delivery performance from multiple perspectives gives businesses clearer insights into what causes delays and shows where operations need to be strengthened.

## **1.2. Main Business Question**
What can an analysis of delivery performance across different operational dimensions reveal about the Olist Marketplace?

## **1.3. Research Questions**
This project addresses the main business question through five research questions:
1. How does the Olist Marketplace perform in terms of delivery reliability and timeliness?
2. How does delivery performance relate to customer satisfaction in the Olist Marketplace?
3. How does delivery performance vary across different product categories in the Olist Marketplace?
4. How does delivery performance vary across different sellers in the Olist Marketplace?
5. How does delivery performance vary across different customer locations in the Olist Marketplace?

## **1.4. Project Objectives**
Olist Marketplace across different operational dimensions and understand its relationship with customer satisfaction. Specifically, this project aims to:
1. Evaluate overall delivery performance in terms of delivery reliability and timeliness.
2. Examine the relationship between delivery performance and customer satisfaction.
3. Identify variations in delivery performance across product categories.
4. Assess differences in delivery performance among sellers.
5. Analyze geographic variations in delivery performance across customer locations.

# **2. Dataset & Scope**
## **2.1. Dataset Sources**
This project uses the Brazilian E-Commerce Public Dataset by Olist, sourced from Kaggle which consists of multiple relational tables covering different aspects of marketplace operations, including orders, customers, sellers, products, order items, payments, reviews, and geolocation data.These datasets are used to evaluate delivery performance across various operational perspectives and explore its relationship with customer satisfaction.

## **2.2. Dataset Description**

The dataset consists of nine CSV files from the Olist Marketplace. These files are stored in a single SQLite database and organized into relational tables.

The database includes the following tables:

| Table | Description |
|---|---|
| `olist_customers_dataset` | Contains customer information, including customer IDs, unique customer IDs, ZIP code prefixes, cities, and states. |
| `olist_geolocation_dataset` | Contains geographic information associated with ZIP code prefixes, including latitude, longitude, city, and state. |
| `olist_order_items_dataset` | Contains information about individual items within each order, including oder IDs, order item IDs, product IDs, seller IDs, shipping limit dates, prices, and freight values. |
| `olist_order_payments_dataset` | Contains payment information for each order, including order IDs, payment sequentials, payment types, installment counts, and payment values. |
| `olist_orders_dataset` | Contains order-level information, including order IDs, customer IDs, order status, purchase timestamps, approval timestamps, delivery timestamps, actual delivery dates, and estimated delivery dates. |
| `olist_products_dataset` | Contains product-level information, including product IDs, product categories, product dimensions, and weight. |
| `olist_sellers_dataset` | Contains seller information, including seller IDs, ZIP code prefixes, cities, and states. |
| `product_category_name_translation` | Provides English translations of product category names originally recorded in Portuguese. |

Different combinations of tables are selected depending on the requirements of each research question. This allows the analysis to focus on specific aspects of marketplace operations without requiring all tables to be used in every analysis. 

Data quality checks were also performed to identify potential issues that could affect the reliability of the analysis. The specific preparation steps and quality checks applied to each research question are described in their respective sections.

## **2.3. Overall Project Scope**
This project focuses on evaluating delivery performance in the Olist Marketplace across five different operational dimensions:

1. **Overall Delivery Performance:** Evaluating delivery reliability and timeliness by examining on-time and late deliveries.
2. **Customer Satisfaction:** Investigates the relationship between delivery performance and customer review scores.
3. **Product Categories:** Analyzing variations in delivery performance across different product categories.
4. **Seller Performance:** Analyzing delivery performance across sellers to identify differences in delivery reliability.
5. **Customer Locations:** Analyzing geographic variations in delivery performance across customer locations.

## **2.4. Analysis Period**
Based on the available order data in the Olist dataset, this project analysis covers e-commerce transactions recorded between **September 2016 and August 2018**. This period provides the historical context for examining delivery performance across different operational dimensions. The specific time range used in each research question may vary depending on data availability and the inclusion criteria applied to the analysis.

# **3. Methodology**
## **3.1. Tools Used**
The following software were used throughout this porject: SQLite, Visual Studio Code, Jupyter Notebook, Git, and GitHub.

## **3.2. Data Preparation & Quality Assessment**
To ensure data integrity, relevant datasets were prepared to ensure they were suitable for each research question. The preparation process included selecting relevant tables, joining datasets where necessary, filtering records based on the analysis requirements, and handling missing or inconsistent values. The specific preparation steps and quality checks applied to each research question are detailed in their respective sections.

# **4. Research Questions & Analysis**
## **4.1. RQ1 - Delivery Performance Analysis**
### **4.1.1. Business Question & Objectives**
#### **A. Business Question**
How well is Olist Marketplace performing in terms of delivery?

#### **B. Objectives**
The objectives of this analysis are to:
1. Evaluate delivery performance based on on-time and late deliveries.
2. Examine the distribution of delivery delays to understand the severity late deliveries.
3. Examine monthly delivery performance by tracking changes in both the number and proportion of late deliveries over time.

### **4.1.2. Metrics & Definitions**
This analysis uses several metrics to evaluate delivery performance and examine delivery delays.

|  **Metric** | **Definition** |
| --- | --- |
| **Delivery Status**| Orders are classified into two categories based on the comparison between the actual delivery date and the estimated delivery date: <br>**- On Time:** Orders delivered on or before the estimated delivery date.<br>**- Late:** Orders delivered after the estimated delivery date. |
| **On-time Delivery Rate** | The proportion of eligible orders delivered on or before the estimated delivery date, calculated as:<br><br>On-time Delivery Rate = (On-time Orders/Eligible Orders) x 100% |
| **Late Delivery Rate** | The proportion of eligible orders delivered after the estimated delivery date, calculated as: <br><br>Late Delivery Rate = (Late Orders/Eligible Orders) x 100% |
| **Late Delivery Duration** | The number of days an order is delayed beyond its estimated delivery date, calculated as: <br><br>Delay Days = Actual Delivery Date - Estimated Delivery Date <br><br>Only order with a positive delay duration are included in the late delivery duration analysis. |
| **Monthly Late Delivery Frequency** | The number of late orders grouped by their purchase month, using the order purchase timestamp as the reference.|
| **Monthly Late Delivery Rate** | The proportion of late orders relative to all eligible orders within the same purchase month, calculated as: <br><br>Monthly Late Delivery Rate = (Monthly Late Orders/Monthly Eligible Orders) x 100% |

### **4.1.3. Data Preparation & Quality Assessment**
#### **A. Duplicate Check**
Duplication were checked to ensure that each order was appropriately represented at order level, as duplicates could affect the accuracy of delivery performance calculations. The `order_id` column was examined to identify potential duplicate records. The result showed that **no duplicate `order_id` values were found**, indicating that each row represents a unique order.

#### **B. Logical Consistency Check**
Logical consistency check was performed on `order_purchase_timestamp` column and `order_delivered_cust_date` column. The check verified that the purchase timestamp occured before the time an order arrived at customers. The result showed that all orders with available timestamps followed this expected chronological sequence, indicating **no logical inconsistencies were found** between the two columns.

#### **C. Null Value Check & Data Filtering**
NULL value were checked to ensure that all columns that will be used have all the information needed. The columns that were checked consist of `order_id`, `order_purchase_timestamp`, `order_delivered_cust_date`, and `order_estimated_delivery_date`. The result showed in table below:
| Total Order | NULL order_id | NULL purchase | NULL delivered_cust | NULL estimated_delivery |
| :---: | :---: | :---: | :---: | :---: |
| 99441 | 0 | 0 | 2,965 | 0 |

The table above showed that there were 2,965 orders with NULL value in `order_delivered_cust_date`. This result could indicate several possibilities, such as packages had not yet been delivered to customer, orders that were still in transit, or canceled order. Therefore, the `order_satus` column was examined to investigate these missing values. The result are shown below:

| Order Status | Total Orders | NULL delivered_cust |
| :---: | :---: | :---: |
| approved | 2 | 2 |
| canceled | 625 | 619 |
| created | 5 | 5 |
| delivered | 96,478 | 8 |
| invoiced | 314 | 314 |
| processing | 301 | 301 |
| shipped | 1,107 | 1,107 |
| unavailable | 609 | 609 |

The table above revealed two types of inconsistencies between `order_status` and `order_delivered_cust_date`. First, 8 orders with `delivered` status had missing delivery timestamps. Second, 6 orders with a `canceled` status had recorded delivery timestamps, which should not be expected for canceled orders. These records were considered anomalous due to the inconsistency between their order statuses and delivery timestamps. Therefore, they were excluded from the analysis. Other records with NULL values in `order_delivered_cust_date` were also excluded, as their actual delivery dates were unavailable. 

This filtering ensured that only order with valid delivery timestamps were included in the delivery performance analysis. As a result, a total of **96,470 orders** with valid delivery timestamps were retained for further analysis and saved as `delivery_performance` view.

### **4.1.4. Analysis & Findings**
#### **A. Delivery Performance Classification**
| Delivery Status | Total Orders | Percentage |
| :---: | :---: | :---: |
| On-time | 88,644 | 91.89% |
| Late | 7,826 | 8.11% |
| Total | 96,470 | 100% |

The delivery performance analysis classified 96,470 orders into two categories: late and on-time deliveries. The results showed that 88,644 orders (91.89%) were delivered on time, while 7,826 orders (8.11%) were delivered late. This indicates that the majority of orders were successfully delivered within the estimated delivery date. However, approximately 8 out of every 100 orders experienced delivery delays.

#### **B. Late Delivery Distribution Analysis**
**Descriptive Statistics**

| Total | Mean | Standar Dev | Min | Q1 | Q2 | Q3 | Max |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| 7,826 | 9.55 | 13.95 | 0.003 | 1.87 | 5.81 | 11.82 | 188.98 |

Descriptive statistics were used to examine the duration of late deliveries across 7,826 orders. The results showed that the average delivery delay was approximately 10 days, while the median delay was approximately 6 days. This indicates that half of the late orders experienced delays of approximately 6 days or less.

The minimum delay was approximately 0.003 days, indicating that the order was delivered jus a few minutes after the estimated delivery date, while the maximum delay reached 199 days. The first quartile (Q1) was 1.87 days, meaning that 25% of late orders experienced delays of up to approximately 2 days. Meanwhile, the third quartile (Q3) was 11.82 days, indicating that 75% of late orders experienced delays of up to approximately 12 days.

**Delay Distribution**

The histogram below illustrates the distribution of late delivery durations.

![Late Delivery Duration Histogram](figures/RQ1_late_delivery_hist.png)

The histogram shows a highly right-skewed distribution of late delivery durations. Most late orders experienced relatively short delays, while the frequency decreased sharply as the delay duration increased. However, a small number of orders experienced considerably longer delays, with some extending to nearly 190 days. This pattern indicates that while the majority of late deliveries were delayed for relatively short periods, a few orders experienced extremely long delays.

**Outlier Detections**

To detect potential outliers in late delivery durations, the Interquartile Range (IQR) method was applied. The upper bound was approximately 27 days, categorizing any deliveriy exceeding this limit as an outlier. In total of 505 orders, representing 6.45% of all late orders were identifed as outliers. This indicates that only a small proportion of late orders experienced exceptionally long delays, while the remaining 93.55% had delays within the IQR-based upper boundary.

![Late Delivery Boxplot](figures/RQ1_boxplot.png)

The boxplot also shows several extreme values past the upper whisker, reflecting the small proportion of orders with considerably longer delivery delays.

#### **C. Monthly Delivery Performance Analysis**

Monthly delivery performance was evaluated by grouping orders according to their purchase month. Two metrics were used in this analysis are the monthly number of late deliveries and the monthly late delivery rate. Evaluating both metrics together provide different perspectives on delivery performance over time.

**Monthly Late Delivery Count**

This metric shows the number of orders delivered later than their estimated delivery dates in each purchase month.

![Monthly Late Delivery Count](figures/RQ1_monthly_late_deliveries.png)

The chart shows that the number of late deliveries generally increased throughout 2017 and reached a significant peak of 1,496 late orders in March 2018. Another notable spike occurred in November 2017, at 1,043 late orders. Following the peak in March 2018, the number of late deliveries decreased considerably in April 2018 to 361 orders.

**Monthly Late Delivery Rate**

Whereas the previous chart shows the number of late deliveries, the monthly late delivery rate measures the proportion of late orders relative to the total number of orders purchased in each month.

![Monthly Late Delivery Rate](figures/RQ1_monthly_late_deliveries_rate.png)

The monthly late delivery rate shows a similar upward tren to the volume pattern in several months, with noticeable increases in November 2017, February 2018, and March 2018. The highest rate occurred in March 2018, reaching 21.36%, indicating that approximately one in five orders placed that month arrived late. The rate then dropped to 5.31% in April 2018.

**Overall Interpretation**

Taken together, the findings indicate that delivery performance fluctuated over time, with March 2018 showing the weakest performance in both total delayed orders and overal delay date. The sharp drop in the late delivery rate in April 2018 suggests an improvement in delivery performance compared to the previous month. However, further investigation would be needed to identify the factors contributing to these monthly fluctuations.

### **4.1.5. Business Insights & Recommendations**
#### **A. Business Insights**

Based on the delivery performance analysis, four key insight stand out:

**1. Delivery delays remain a concern despite strong on-time performance.**

Although 91.89% of eligible orders were delivered on time, 8.11%, roughly 8 in every 100 orders, still experienced delivery delays. Even though the majority of orders met their estimated delivery dates, late arrivals remain an area that requires attention to maintain a reliable delivery service and customer satisfaction.

**2. Most late deliveries experienced relatively short delays, but some orders faced exceptionally long delays.**

Half of the late orders were delayed by 6 days or less. At the same time, the IQR method identified 505 potential outliers, representing 6.45% of all late orders, with delays exceeding approximately 27 days. These exceptionally long delays may indicate specific delivery issues that require further investigation.

**3. Delivery performance fluctuated significantly over time.**

Monthly trends showed noticeable fluctuations in delivery performance, especially from late 2017 into early 2018. March 2018 recorded the highest late delivery rate at 21.36%, meaning that approximately one in five orders placed that month arrived late. This suggests that delivery performance was not consistent throughout the analysis period.

**4. Late delivery volume and rate provide different perspectives on delivery performance.**

Late delivery count measures total delayed volume, whereas the late delivery rate indicates the proportion of delayed orders relative to total orders. Considering both metrics is important because a high number of late orders does not necessarily indicate poor delivery performance if the total order volume is also high. Monitoring both metrics provides a far more balanced understanding of delivery performance over time.

#### **B. Recommendations**

Based on the identified business insights, several recommendations can be proposed to improve delivery performance:

**1. Improve delivery reliability through regular performance monitoring.**

Olist should implement regular monitoring of the proportion of late deliveries to identify whether delivery performance is improving or declining. Evaluating delivery performance consistently can help the business identify potential issues early and take corrective actions before delays become more widespread.

**2. Investigate orders with exceptionally long delivery delays.**

Orders delayed beyond 27 days should be examined further to identify potential recurring issues. Olist could investigate relevant order details, such as seller location, customer location, and delivery partner, to pinpoint whether certain factors are associated with exceptionally long delays.

**3. Pay closer attention to periods with high late delivery rates.**

Olist should monitor monthly delivery performance to identify periods with unusually high late delivery rates, such as March 2018 when the late rate hit 21.36%. Examining operational conditions during such periods could help identify potential factors contributing to the increase in delivery delays and support better planning in the future.

**4. Monitor both late delivery count and late delivery rate.**

Evaluations of monthly delivery performance should consistently feature both total late order counts and the late delivery rate. The late delivery count helps measure the volume of delayed orders, while the late delivery rate provides a clearer view of delivery performance relative to total order volume. Monitoring both metrics can support more accurate performance evaluations and better-informed business decisions.

## **4.2. RQ2 - Delivery Performance & Customer Satisfaction**
### **4.2.1. Business Question & Objectives**
#### **A. Business Question**
How does delivery performance relate to customer satisfaction in the Olist Marketplace?
#### **B. Objectives**
1. Compare average customer review scores between on-time and late deliveries.
2. Analyze and compare the distribution of customer review scores across on-time and late deliveries.
3. Evaluate the association between delivery performance and customer satisfaction using statistical testing.

### **4.2.2. Metrics & Definitions**
|  **Metric** | **Definition** |
| --- | --- |
| **Delivery Status**| Orders are classified into two categories based on the comparison between the actual delivery date and the estimated delivery date: <br>**- On Time:** Orders delivered on or before the estimated delivery date.<br>**- Late:** Orders delivered after the estimated delivery date. |
| **Review Score** | Customer rating assigned to an order, measured on a scale from 1 (lowest rating) to 5 (highest rating).|
| **Average Review Score** | The average customer review score for each delivery status group. |


### **4.2.3. Data Preparation & Quality Assessment**
#### **A. Dataset Preparation**

The analysis for RQ2 integrated two datasets:  `delivery_performance` and `order_reviews_dataset`. The `delivery_performance` view (derived from `orders_dataset`) was used as the primary dataset. It contains orders with a `delivered` status and non-null actual delivery dates. The review dataset was cleaned before joining it with `delivery_performance` to ensure that each order was associated with only one review record.

#### **B. Data Quality Assessment**
The initial `order_reviews_dataset` contained **99,224 records**. During the quality assessment, duplicate `review_id` values were identified:

- A total of 789 `review_id` values appeared more than once, representing 1,603 records.
- All duplicated `review_id` values had consistent review attributes, including review scores, comments, and timestamps, but were associated with multiple `order_id` values.
- Further investigation revealed that these duplicated review IDs were associated with the same customer but could be linked to multiple orders. Some of these order relationships also showed inconsistencies when compared with purchase and review creation timestamps.

Several additional checks were performed to investigate these relationships, including examining customer identities, order statuses, purchase timestamps, and seller associations. However, the underlying cause of these inconsistencies could not be established using the available dataset.

Since it was not possible to reliably determine which order each duplicated review was originally intended to represent, **all records associated with duplicated `review_id` values were excluded** rather than arbitrarily assigning reviews to orders.

After this step, 97,621 records remained. A secondary check resolved 91 redundant `order_id` entries by filtering for the latest `review_creation_date` per order.

#### **C. Final Dataset**

After the cleaning process, the resulting review dataset contained 97,530 records, with unique `review_id` and `order_id` values.

The cleaned review dataset was then joined with `delivery_performance` using an INNER JOIN on `order_id`. The resulting dataset contained **94,774 records**, with no duplicate orders or reviews, excluding 2,756 records without corresponding valid delivered orders. 

### **4.2.4. Analysis & Findings**
#### **A. Delivery Performance and Average Review Score**

| **Delivery Status** | **Total Orders** | **Percentage** | **Average Review Score** |
| :---: | :---: | :---: | :---: |
| Late | 7,571 | 92.01% | 2.57 |
| On-time | 87,203 | 7.99% | 4.3 |

The analysis was conducted using 94,774 delivered orders with valid delivery statuses and customer review scores. Of these orders, 87,203 orders (92.01%) were delivered on time, whereas 7,571 (7.99%) experienced late delivery. When comparing average review scores, on-time deliveries received an average score of 4.30 out of 5, considerably higher than late deliveries, which received an average score of 2.57 out of 5.

This baseline comparison suggests a noticeable difference in customer satisfaction between the two delivery groups, with on-time deliveries associated with higher average review scores.

#### **B. Review Score Distribution by Delivery Status**

To further examine the relationship between delivery performance and customer satisfaction, the distribution of review scores was analyzed separately for on-time and late deliveries.

| **Review Score** | **Late Orders** | **Late (%)** | **On-time Orders** | **On-time (%)**
| :---: | :---: | :---: | :---: | :---: |
|1|3495|46.16%|5672|6.5%|
|2|593|7.83%|2280|2.61%|
|3|865|11.43%|6938|7.96%|
|4|933|12.32%|17787|20.4%|
|5|1685|22.26%|54526|62.53%|
|**Total**|**7,571**|**100%**|**87,203**|**100%**|

The following 100% stacked bar chart illustrates the proportion of each review score within on-time and late deliveries.

![Review Score Distirbution Stack Bar](figures/RQ2_stack_bar.png)

The results show contrasting patterns in customer reviews:
- **Late deliveries**: 46.16% of orders received a review score of 1, while 53.99% received scores of either 1 or 2. 
- **On-time deliveries**: 62.53% of orders received a score of 5, and 82.93% received scores of either 4 or 5.

The contrast is particularly noticeable at both ends of the rating scale. Late deliveries have a substantially higher proportion of the lowest review score (1-star), whereas on-time deliveries are predominantly associated with higher review scores. This pattern suggests that customers tend to provide less favorable reviews for late delivery orders.

#### **C. Statistical Test and Effect Size**
A Mann–Whitney U test was performed to determine whether the observed difference in review score distributions was statistically significant.

The test resulted in a p-value < 0.001, indicating a **statistically significant difference in review score distributions between on-time and late deliveries**. Therefore, the null hypothesis of equal review score distributions is rejected.

Cliff's Delta was also calculated to assess the strength of this difference. The resulting value was 0.5546, indicating **a large effect size**. Its positive value suggests that **on-time deliveries tend to receive higher review scores than late deliveries**.

Overall, the statistical test confirm the descriptive findings, demonstrating a strong relationship between delivery performance and customer satisfaction in the analyzed dataset.

### **4.2.5. Business Insights & Recommendations**
#### **A. Business Insights**
Based on the delivery performance and customer satisfaction analysis, three key insights stand out:

1. **On-time fulfillment maximizes positive reviews.** On-time deliveries tend to receive more favorable reviews, with 82.93% receiving scores of 4 or 5. In contrast, 53.99% of late deliveries receive scores of 1 or 2.

2. **Late deliveries are associated with a higher proportion of negative customer reviews.** Nearly half (46.16%) of late deliveries receive the lowest review score (1-star), compared to only 6.50% of on-time deliveries. This highlights the potential consequences of delivery delays for customer experience.

3. **Delivery performance is an important aspect of the overall customer experience.** The statistically significant difference and large effect size (Cliff's Delta = 0.5546) reinforce the importance of maintaining reliable delivery performance in the Olist Marketplace.

#### **B. Recommendations**

1. **Prioritize the reduction of late deliveries.** Olist should focus on improving delivery reliability by identifying operational factors that contribute to delays and working with relevant logistics partners to resolve recurring issues.

2. **Monitor delivery performance alongside customer satisfaction.** Delivery status and customer review scores should be monitored together to identify potential declines in customer experience associated with delivery delays.

3. **Establish early intervention for delayed orders.** Orders at risk of missing their estimated delivery dates should be identified early. Early customer notifications and appropriate support measures could help manage customer expectations and reduce dissatisfaction.

## **4.3. RQ3 - Delivery Delays by Product Category**
### **4.3.1. Business Question & Objectives**
#### **A. Business Question**
How does delivery performance vary across different product categories in the Olist Marketplace?

#### **B. Objectives**
1. Examine the distribution of orders across different product categories.
2. Evaluate and compare late delivery rates across product categories to identify categories with higher delivery delays.
3. Assess whether categories with high late delivery rates are influenced by relatively low order volumes.
4. Visualize delivery performance across product categories to highlight differences and identify notable patterns.

### **4.3.2. Metrics & Definitions**
|  **Metric** | **Definition** |
| --- | --- |
| **Delivery Status**| Orders are classified into two categories based on the comparison between the actual delivery date and the estimated delivery date: <br>**- On Time:** Orders delivered on or before the estimated delivery date.<br>**- Late:** Orders delivered after the estimated delivery date. |

### **4.3.3. Data Preparation & Quality Assessment**
### Data Preparation & Quality Assessment

Several data quality issues were identified in the datasets used for the category-level delivery analysis.

- **Missing Product Categories:** Out of 32,951 products across 73 categories, 610 products had missing product category information in `products_dataset`. These products accounted for 1,603 order item records and were excluded from the analysis. After filtering, the clean products dataset contained 32,341 products across 73 categories.

- **Missing Category Translations:** The `category_name_translation_dataset` contained English translations for 71 of the 73 product categories. Two categories, `pc_gamer` and `portateis_cozinha_e_preparadores_de_alimentos`, had no available translations, accounting for 9 and 15 order item records, respectively. These 24 records were retained using their original category names.

- **Order Items and Delivery Data Integrity:** The `order_item_dataset` contained 112,650 records representing 98,666 unique orders and 32,951 unique products. No missing values were found in `order_id` or `product_id`. All 96,470 orders in the `delivery_performance` view dataset were successfully matched with order item records.

- **Final Dataset Validation:** The final merged dataset contained 108,652 records, covering 95,138 unique orders and 31,630 unique products. No missing values were identified in the key analytical columns, including order ID, product ID, product category, actual delivery date, and estimated delivery date.

These checks ensured that the resulting dataset contained valid delivery and product category information for the subsequent analysis.

### **4.3.4. Analysis & Findings**
#### **A. Order Distribution Across Product Categories**

![Total Orders per Category](figures/RQ3_total_orders.png)

The analysis covered 73 product categories, with substantial differences in order volume across categories. The `bed_bath_table` category with 9,272 orders was the highest number of orders, followed by `health_beauty` with 8,647 orders and `sports_leisure` with 7,529 orders.

In contrast, several categories recorded considerably fewer orders. For example, `security_and_services` had only 2 orders, while `fashion_childrens_clothes` recorded 7 orders.

The average number of orders per category was 1,313 orders, whereas the median was only 241 orders. This considerable difference indicates that order volume was not evenly distributed, with a relatively small number of categories accounting for substantially higher order volumes than others.

#### **B. Late Delivery Rate Across Product Categories**

![Late Delivery Rate per Category](figures/RQ3_bar_chart.png)

Across the 73 evaluated product categories, late delivery rates ranged from 0% to 16.67%, with a median of 7.39%. The highest late delivery rate was observed in `home_comfort_2` at 16.67%, followed by `furniture_mattress_and_upholstery` at 13.51%, `audio` at 12.93%, and `fashion_underwear_beach` at 12.82%.

However, the categories with the highest late delivery rates did not necessarily have the largest order volumes. For instance, `home_comfort_2` reached its 16.67% rate on just 24 total orders with 4 late deliveries. On the other hand, `audio` at 12.93% rate recorded 348 orders, with 45 late deliveries.

Among the categories with relatively high order volumes, `electronics` recorded a late delivery rate of 9.81% from 2,517 orders. Similarly, `health_beauty` and `bed_bath_table` recorded rates of 8.96% and 8.75%, respectively, despite having more than 8,000 orders each.

The comparison shows that late delivery rates differ across product categories. Nevertheless, the rate should be considered alongside order volume, as categories with relatively few orders can exhibit higher rates based on a small number of late deliveries.

#### **C. Relationship Between Order Volume and Late Delivery Rate**
To further examine whether order volume is associated with late delivery rates, a scatter plot was used to compare the total number of orders and late delivery rate across product categories.

![Total Orders x Late Rate](figures/RQ3_scatter_plot.png)

The scatter plot shows that lower-volume categories exhibit a wider range of late delivery rates. Some have relatively high rates, while others experience very few or no late deliveries. In comparison, categories with higher order volumes generally show late delivery rates within a narrower range.

A Spearman rank correlation test was conducted to assess the relationship between order volume and late delivery rate. The test produced a correlation coefficient of **0.4098** with a p-value of **0.000317**. This results indicates a moderate statistically significant positive correlation between total order and late delivery rate. In other words, categories with higher order volumes tend to have somewhat higher late delivery rates. However, the relationship is not strong enough to suggest that order volume alone explains differences in delivery performance.

The results also indicate that low-volume categories can have highly late delivery rates. Therefore, a high late delivery rate in a category with relatively few orders should be interpreted cautiously, as a small number of late deliveries can result in a noticeably higher percentage. Overall, delivery performance varies across product categories, and both late delivery rates and order volumes should be considered when evaluating category-level delivery performance.

### **4.3.5. Business Insights & Recommendations**
#### A. Business Insights

1. **Delivery performance varies across product categories.** Late delivery rates ranged from 0% to 16.67%, with a median of 7.39%. This indicates that delivery reliability differs across all product categories, highlighting the need to evaluate performance at the category level.

2. **Categories with the highest late delivery rates do not necessarily have the largest order volumes.** For instance, `home_comfort_2` recorded the highest late delivery rate at 16.67%, but had only 24 orders. In contrast, high-volume categories such as `bed_bath_table` and `health_beauty` recorded 811 and 775 late orders, respectively, in spite of having lower late delivery rates of 8.75% and 8.96%.

3. **Low-volume categories tend to exhibit greater variability in late delivery rates.** Categories with lower total orders showed a wider range of delivery performance, meaning that a small number of late orders can substantially increase their late delivery rates. Therefore, these rates should be interpreted alongside their order volumes.

4. **Order volume has a moderate positive association with late delivery rate.** The Spearman correlation coefficient of 0.4098 indicates that categories with higher order volumes tend to have somewhat higher late delivery rates. This suggests that high-volume categories also deserve attention when evaluating delivery performance, rather than focusing only on categories with the highest percentages.

### Recommendations

1. **Prioritize categories based on both late delivery rates and the number of late orders.** Olist should consider both metrics when evaluating categories that require operational attention. Categories with high late delivery rates may indicate potential delivery performance issues, while high-volume categories with substantial numbers of late orders may represent a larger share of delayed customer orders.

2. **Investigate categories with consistently high late delivery rates.** Categories such as `home_comfort_2`, `furniture_mattress_and_upholstery`, `audio`, and `fashion_underwear_beach` should be examined further to identify potential operational factors contributing to their relatively high delay rates.

3. **Monitor delivery performance in high-volume categories.** Categories such as `bed_bath_table`, `health_beauty`, and `electronics` should receive attention because even relatively moderate late delivery rates can correspond to substantial numbers of delayed orders. Monitoring these categories could help Olist identify opportunities to reduce the overall number of late deliveries.

4. **Consider order volume when interpreting category-level delivery rates.** Categories with relatively few orders should be monitored over a longer period before drawing strong conclusions about their delivery performance. This would help distinguish persistent delivery issues from fluctuations caused by limited order volumes.

## **4.4. RQ4 - Seller Delivery Performance**
### **4.4.1. Business Question & Objectives**
#### **A. Business Question**
How does delivery performance vary across different sellers in the Olist Marketplace?

#### **B. Objectives**
1. Examine the distribution of orders across different sellers.
2. Evaluate and compare late delivery rates across sellers to identify sellers with higher delivery delays.
3. Assess whether sellers with high late delivery rates are influenced by relatively low order volumes.
4. Visualize delivery performance across sellers to highlight differences and identify notable patterns.

### **4.4.2. Metrics & Definitions**

|  **Metric** | **Definition** |
| --- | --- |
| **Delivery Status**| Orders are classified into two categories based on the comparison between the actual delivery date and the estimated delivery date: <br>**- On Time:** Orders delivered on or before the estimated delivery date.<br>**- Late:** Orders delivered after the estimated delivery date. |

### **4.4.3. Data Preparation & Quality Assessment**
The preparation process involved checking the `order_items_dataset`, checking the `delivery_performance` view dataset, and validating the relationship between both datasets.

**A. Order Items Dataset:** The dataset contained 112,650 records, representing 98,666 unique orders and 3,095 unique sellers. No missing values were found in the `order_id` and `seller_id` columns. 

**B. Delivery Performance Dataset:** The `delivery_performance` view contained 96,470 delivered orders. No duplicate or missing values were found in the `order_id` column. This view was used instead of the original orders dataset because it had already been filtered to include delivered orders with valid actual delivery dates.

**C. Order Matching:** All 96,470 orders included in the `delivery_performance` had valid seller information attached in `order_item_dataset`.

**D. Final Dataset Validation:** The combined `rq4_seller_delivery` view contained 110,189 records, representing 96,470 unique orders and 2,970 unique sellers. The number of records is higher than the number of unique orders because a single order could include products from multiple sellers. Consequently, the same order could be associated with more than one seller.

### **4.2.4. Analysis & Findings**
#### **A. Order Distribution Across Sellers**

The analysis examined 2,970 sellers with a total of 96,470 orders. The distribution of orders across sellers was highly uneven, with most sellers having relatively few orders and only a small proportion managing much larger order volumes.

![Total Order Histogram](figures/RQ4_total_order_hist.png)

This pattern is also reflected in the descriptive statistics. The average number of orders per seller was approximately 32 orders , while the median was only 7 orders. The highest order volume reached 1,819 orders for a single seller, whereas the lowes was just 1 order. The large difference between the mean and median indicates a strongly right-skewed distribution which is also shown in the histogram above, suggesting that order volume was concentrated among a small number of sellers.

#### **B. Delivery Performance Across Sellers**

This are the descriptive statistics for late delivery volume and late delivery rate:

|   | **count** | **mean** | **std** | **min** | **Q1** | **Q2** | **Q3** | **max** |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Late Orders Rate** | 2970 | 8.24 | 16.84 | 0 | 0 | 0 | 10 | 100 |
| **Late Orders Volume** | 2970 | 2.64 | 9.38 | 0 | 0 | 0 | 2 | 195 |


The delivery performance varied across sellers. Based on the descriptive statistics, the average late delivery rate was 8.25%, while at least half of the sellers recorded no late deliveries within the analyzed dataset. The distribution of late delivery rates was also strongly right-skewed, as illustrated by the histogram below, with most sellers concentrated at relatively low late delivery rates.

![Late Rate Histogram](figures/RQ4_late_rate_hist.png)

However, some sellers had high late delivery rates reaching 100%. These high percentages need to be interpreted carefully as sellers with low order volume could make their late delivery rate inflated when only a few orders were late.

![Late Orders Histogram](figures/RQ4_late_order_hist.png)

A similar right-skewed pattern appeared in the distribution of late order volumes. The descriptive statistics and histogram showed that most sellers had relatively few late orders, while only a small group had much larger numbers of late orders. For instance, the seller with the highest number of late orders recorded 195 late orders out of 1,772 total orders, corresponding to a late delivery rate of 11%.

This comparison highlights that a high late delivery rate does not necessarily related to a high number of late orders. Sellers with small order volumes may have high late delivery rates despite contributing relatively few late orders, while sellers handling larger volumes may have for more late orders even with comparatively moderate rates. Therefore, both order volume and late delivery rate are important metrics when evaluating seller-level delivery performance.

#### **C. Relationship Between Seller Order Volume and Late Delivery Rate**

![late order x late rate](figures/RQ4_scatter.png)

The scatter plot showed that sellers that had relatively low order volumes had much greater variability in late delivery rates, ranging from 0% to 100%. On the other hand, sellers with larger order volumes generally had late delivery rates below 20%, showing a more concentrated distribution.

To further evaluate the relationship between seller order volume and late delivery rate, a Spearman rank correlation test was conducted. The result showed a moderate positive correlation (ρ = 0.450), which was statistically significant (p < 0.001).

This indicates that sellers handling more orders tend to have relatively higher late delivery rates. However, the correlation alone does not prove a causal relationship between order volume and delivery delays.

Overall, the findings demonstrate that seller-level delivery performance varies considerably. Evaluating sellers based solely on late delivery rates could lead to misleading conclusions, especially for sellers with low order volumes. Therefore, considering both late order volume and late delivery rate provides a more balanced assessment of delivery performance across sellers.

### **4.2.5. Business Insights & Recommendations**
#### **A. Business Insights**

1. **Order distribution is highly concentrated among a small number of sellers.** Most sellers had relatively low volume of orders, while a small proportion manage substantially larger volumes. This is reflected in the difference between the mean order volume (32.93) and median (7), indicating an uneven distribution of orders across sellers.

2. **Late delivery rates vary considerably across sellers.** Although atleast half of the sellers had late delivery rate of 0%, some sellers reached rates as high as 100%. However, these extreme rates were often came from low-order sellers, making their delivery performance more sensitive to individual delayed orders.

3. **High late delivery rates do not necessarily indicate the largest contribution to total delayed orders.** Sellers with larger order volumes can accumulate substantial numbers of late deliveries even when their late delivery rates are relatively moderate. For example, one seller recorded 1,577 late orders out of 1,772 total orders, equivalent to an 11% late delivery rate.

4. **Seller order volume has a moderate positive association with late delivery rate.** The Spearman correlation coefficient of 0.450 indicates that sellers handling more orders tend to have relatively higher late delivery rates. This suggests that order volume should be considered when evaluating seller-level delivery performance, although the relationship does not establish causation.

#### **B. Recommendations**

1. **Use both order volume and late delivery rate when evaluating seller performance.** Olist should avoid relying exclusively on late delivery rates when evaluating sellers. Combining order volume and late delivery rates provides a more balanced understanding of delivery performance and helps distinguish sellers with extreme rates due to limited order volumes from sellers handling substantial numbers of delayed orders.

2. **Pay closer attention to sellers handling large order volumes.** Sellers with high order volumes can contribute substantially to the total number of late deliveries, even when their late delivery rates are relatively moderate. Keeping a close eye on their delivery performance could help identify opportunities to reduce the total number of delayed orders.

3. **Interpret delivery performance carefully for sellers with lower order volumes.** Sellers with relatively few orders may have extreme late delivery rates due to a small number of delayed transactions. Their performance should be evaluated over a longer observation period before taking conclusions or actions.

4. **Use seller-level delivery metrics as part of ongoing performance monitoring.** Olist should regularly monitor total orders, late orders, and late delivery rates to identify trends in seller delivery performance and support more informed operational evaluations.

## **4.5. RQ5 - Delivery Performance Across Customer Locations**
### **4.5.1. Business Question & Objectives**
#### **A. Business Question**
How does delivery performance vary across different customer locations in the Olist Marketplace?

#### **B. Objectives**
1. Examine the distribution of orders across different customer locations.
2. Evaluate and compare late delivery rates across customer locations to identify locations with higher delivery delays.
3. Assess whether locations with high late delivery rates are influenced by relatively low order volumes.
4. Visualize delivery performance across customer locations to highlight differences and identify notable patterns.

### **4.5.2. Metrics & Definitions**
### **4.5.3. Data Preparation & Quality Assessment**
The preparation process involved checking the `delivery_performance` view dataset and `customers_dataset`, and validating the relationship between both datasets.

**A. Delivery Performance Dataset:** The `delivery_performance` view contained 96,470 delivered orders. No duplicate or missing values were found in the `order_id` column. This view was used instead of the original orders dataset because it had already been filtered to include delivered orders with valid actual delivery dates.

**B. Customers Dataset:** The dataset contained 99,441 records, representing 99,441 unique `customer_id` indicating ther were no duplicate customers IDs. Moreover, there were 96,096 unique customers based on `customers_unique_id`, representing the actual number of total customers. The dataset also contained 27 customer states and no NULL values were found in the `customer_id` and `customer_state` columns.

**C. Order Matching:** All 96,470 orders included in the `delivery_performance` had valid seller information attached in `customers_dataset`.

**D. Final Dataset Validation:** The combined `rq5_cust_location_delivery` view contained:
- 96,470 records.
- 96,470 unique orders.
- 93,350 unique customers based on customer_unique_id.
- 27 customer states.

### **4.5.4. Analysis & Findings**
#### **A. Order Distribution Across Customer States**

![Total Order Histogram](figures/RQ5_total_order_bar.png)

The analysis examined 27 customer states with a total of 96,470 orders. The distribution of orders across sellers was highly uneven, with most states recording relatively low order volumes, while only a small proportion managing much larger order volumes.

![Total Order Histogram](figures/RQ5_total_order_his.png)

This pattern is also reflected in the descriptive statistics. The average number of orders per state was approximately 3,573 orders , while the median was only 886 orders. The highest order volume reached 40,494 orders for a single state, whereas the lowest was just 41 orders. The large difference between the mean and median indicates a strongly right-skewed distribution which is also shown in the histogram above, suggesting that order volume was concentrated among a small number of customer states.

#### **B. Delivery Performance Across Customer States**
This are the descriptive statistics for late delivery volume and late delivery rate:

|   | **count** | **mean** | **std** | **min** | **Q1** | **Q2** | **Q3** | **max** |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Late Orders Rate** | 27 | 10.44 | 5.10 | 2.88 | 6.33 | 10.80 | 13.12 | 23.93 |
| **Late Orders Volume** | 27 | 289.85 | 532.85 | 3 | 51 | 117 | 245 | 2387 |


The delivery performance varied across customer states. Based on the descriptive statistics, the average late delivery rate was 10.44%, while at least half of the states have late rate not more than 10.80%. The late delivery rate ranged from 2.88% to 23.93%.

![Late Rate Histogram](figures/RQ5_late_rate_hist.png)

The distribution of late delivery rates was slightly right-skewed, as illustrated by the histogram above, with most customer states recording late delivery rates below 15% and only three states had late delivery rates more than 15%

![Late Orders Histogram](figures/RQ5_late_order_hist.png)

A similar right-skewed pattern appeared in the distribution of late order volumes. The descriptive statistics showed that the average number of late orders was approximately 290 orders per state, while the median was 117 orders. Most states recorded fewer than 500 late orders, whereas only three states had more than 500 late orders. The highest late order volume reached 2,387 orders in a single state.

Comparing late delivery rates and late order volumes reveals different aspects of delivery performance across customer states as high late rates do not always align with high volume of late orders, as instance:
- Alabama (AL): Highest late delivery rate (23.93%), but low total volume (95 late orders out of 397).

- Sao Paulo (SP): Low late delivery rate (5.98%), but highest in total late volume (2,387 late orders). 

- Rio de Janeiro (RJ): High volume and high rate combined (1,664 late orders; 13.47% late rate).

These findings indicate that a high late delivery rate does not necessarily correspond to a high number of late orders. States with relatively low order volumes may have high late delivery rates while contributing fewer late orders overall. Conversely, states with larger order volumes may account for substantially more late orders even when their late delivery rates are relatively low. Therefore, both late delivery rate and late order volume should be considered when evaluating delivery performance across customer states.

#### **C. Relationship Between Order Volume and Late Delivery Rate**

### 3. Relationship Between Order Volume and Late Delivery Rate

![Relationship Between Order Volume and Late Delivery Rate](figures/RQ5_scatter.png)

The scatter plot above showed that customer states with relatively smaller order volumes exhibited considerable variability in late delivery rates, ranging from approximately 2.88% to 23.93%. On the other hand, higher-volume states generally recorded late delivery rates below 15%. However, the distribution did not show a clear pattern indicating that higher order volumes were consistently associated with higher or lower late delivery rates.

To further evaluate the relationship between order volume and late delivery rate, a Spearman rank correlation test was conducted. The result showed an extremely weak positive correlation (ρ = 0.012), that was not statistically significant either (p = 0.9518).

This result provide no statistical support to suggest a monotonic relationship between order volume and late delivery rate across customer states. In other words, states with larger order volumes did not necessarily experience higher late delivery rates, nor did states with smaller order volumes consistently record higher rates.

Overall, the findings demonstrate that delivery performance varies considerably across customer states, regardless of their order volumes. Relying on either late delivery rates or order volumes could lead to incomplete conclusions. Therefore, considering both metrics provides a more balanced assessment of delivery performance and helps distinguish states with relatively high proportions of delayed orders from those contributing larger absolute numbers of late orders.

### **4.5.5. Business Insights & Recommendations**
#### **A. Business Insights**

1. **Order distribution is highly concentrated among a small number of customer states.** Most states recorded relatively low order volumes, while São Paulo (SP) alone accounted for approximately 42% of all analyzed orders, indicating an uneven geographic distribution of demand.

2. **Late delivery rates vary considerably across customer states.** Late delivery rates ranged from 2.88% to 23.93%, with AL, MA, and PI recording rates above 15%, highlighting differences in delivery performance across regions.

3. **High late delivery rates do not necessarily align with the high late volume orders.** AL recorded the highest late delivery rate (23.93%) but only 95 late orders, while SP had the highest late order volume (2,387) despite a relatively low late delivery rate of 5.89%.

4. **Customer state order volume has no significant monotonic relationship with late delivery rate.** The Spearman correlation coefficient of 0.012 (p = 0.9518) indicates that states with larger order volumes do not necessarily have higher late delivery rates.

#### **B. Recommendations**

1. **Prioritize logistics capacity in high-volume customer states.** Olist should ensure adequate delivery resources and logistics capacity in states with the largest order volumes, particularly SP, RJ, and MG.

2. **Pay closer attention to states with high late delivery rates.** States such as AL, MA, and PI should be further investigated to identify potential regional delivery challenges and opportunities for improvement.

3. **Consider both late delivery rates and late order volumes when evaluating regional performance.** Using both metrics provides a more balanced assessment and helps distinguish states with high proportions of delayed orders from those contributing the largest numbers of late orders.

4. **Monitor delivery performance independently across customer states.** Since order volume has no significant monotonic relationship with late delivery rate, Olist should regularly monitor regional delivery metrics rather than assuming that higher order volumes lead to greater delivery delays.

# **5. Overall Business Insights & Recommendations**
## **A. Business Insights**

Based on the findings from the five research questions, several key insights can be identified:

1. **Olist have strong overall delivery performance, but delays remain a concern.** Even though 91.89% of eligible orders were delivered on time, 8.11% still experienced delays. Some late orders also experienced exceptionally long delays, highliting that delivery reliability requires continued improvement.

2. **Delivery performance is closely associated with customer satisfaction.** Late deliveries received considerably lower review scores than on-time deliveries. The statistical analysis also confirmed a significant difference in review score distributions, highliting how on-time fulfillment directly protects the overal customer experience.

3. **Delivery performance varies across product categories, sellers, and customer states.** The analysis showed major differences in late delivery rates and late order volumes across these dimensions. This indicates that delivery delays are not evenly distributed throughout the marketplace, highlighting the importance to evaluate delivery performance at different operational levels

4. **Order volume and late delivery rate provide different perspectives on delivery performance.** High late delivery rates do not necessarily correspond to the largest numbers of delayed orders. This is particularly evident across product categories, sellers, and customer states. Furthermore, the relationship between order volume and late delivery rate differs across these dimensions, indicating that order volume alone cannot explain delivery performance.

## **B. Recommendations**

Based on these findings, several recommendations can be proposed:

1. **Strengthen delivery reliability and reduce exceptionally long delays.** Olist should investigate recurring delivery issues, focusing specifically on delivery with unusually long delays, and work with relevant sellers and logistics partners to improve delivery performance.

2. **Prioritize customer experience when addressing delivery issues.** Given that late deliveries are associated with lower customer review scores, Olist should identify orders at risk of delays, provide timely customer notifications, and appropriate support.

3. **Monitor delivery performance across different operational dimensions.** Olist should regularly monitoring delivery metrics across product categories, sellers, and customer states to identify areas with consistently high late delivery rates and investigate potential operational challenges.

4. **Evaluate delivery performance using both late delivery volume and late delivery rate.** Olist should consider both metrics when prioritizing operational improvements. Late delivery rates help identify areas with a high proportion of delayed orders, while late delivery volumes highlight areas contributing the largest numbers of delays. Combining these metrics leads to more balanced and informed data-driven decisions.

# **6. Conclusion**

This project evaluated delivery performance in the Olist Marketplace across five operational dimensions: overall delivery reliability, customer satisfaction, product categories, sellers, and customer locations.

The analysis revealed that Olist achieved a relatively high on-time delivery rate of 91.89%. However, 8.11% of eligible orders were still delivered late, with some experiencing exceptionally long delays. This indicates that despite generally strong delivery performance, delays remain an operational challenge that requires attention.

The findings also demonstrated a strong relationship between delivery performance and customer satisfaction. Orders delivered on time generated considerably higher review scores than late orders, with statistical testing confirming a significant difference between the two groups. This highlights the importance of delivery reliability in maintaining a positive customer experience.

Furthermore, delivery performance varied across product categories, sellers, and customer states. The analysis identified differences in late delivery rates and late order volumes across these operational dimensions. While order volume showed a moderate positive association with late delivery rates across product categories and sellers, no statistically significant relationship was found across customer states. These findings indicate that delivery performance is influenced by variations across different operational dimensions and cannot be evaluated based on order volume alone.

Overall, this project highlights the necessity of multi-dimensional approach on delivery performance. Considering delivery timeliness, customer satisfaction, late delivery volume, and late delivery rates together provides a more comprehensive understanding of marketplace operations. These insights can help Olist identify areas requiring improvement, prioritize operational monitoring, and support more informed decisions to improve delivery reliability and customer experience.