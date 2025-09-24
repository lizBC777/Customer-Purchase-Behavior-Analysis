# 🛒 Customer Purchasing Behavior Analysis

This SQL project examines customer segmentation and loyalty trends using an imaginary dataset designed for practice purposes. It’s beginner-friendly yet practical for building job-ready analytical skills.


### The dataset includes 7 columns:
user_id – unique identifier for each customer.

age – customer's age.

annual_income – reported yearly income (USD).


purchase_amount – total purchases made by customer (USD).


loyalty_score – customer's loyalty score (0-100).


region – customer’s region (North, South, East, West).


purchase_frequency – how often customers make purchases in a year.


### The project demonstrates how SQL can be used to:
Analyze customer profiles


Segment clients by age, loyalty, and frequency


Derive insights to support data-driven marketing decisions


You can use this dataset to practice SQL interview questions and to showcase your ability to think analytically, write efficient queries, and derive actionable business insights.

## ⚙️ Project Workflow
### 1. About the Dataset
No cleaning required as it's an imaginary dataset created for practice purposes.



### 2. Key Questions & Summary/Findings:
#### Q1. How many customers does the store have?
a. The dataset contains 238 unique clients (no duplicates).

#### Q2. What is the average income of clients?
a. Average annual income: USD 57,407.56


b. Average monthly income: USD 4,783.96


c. Min annual income = USD 30,000, Max annual income = USD 75,000


#### Q3. What is the client's average annual income by age?
-- use case statement then,

-- use group by 

a. Min age = 22, Max = 55, Avg age = 38


b. Customers older than 40 have the highest annual income.


c. Customers older than 40 also make up the majority of store visitors.


#### Q4. What is the average purchase amount by age?
a. The age group with the highest average purchase income using annual income is those who are older than 40

b. clients who are older than 40 are also the majority who visit this store and have the highest average purchase income



#### Q5. What is the average income and purchase amount by loyalty score?
a. Min loyalty score = 3, Max = 9.5, Avg = 6.79


b. Higher loyalty scores are strongly correlated with higher income and purchase amounts.


#### Q6. What is the average income and purchase amount by purchase frequency(2-part question)?
-- Calculate for all

a. Min_pf = 10, max_pf = 28 and avg_pf = 19.79

b. The higher the purchase frequency, the higher the average income and purchase amount.

c. The group that has the highest number of clients is those with a purchase frequency between 17 and 23, not the highest frequency group

d. Conclusion: the marketing team should target both the clients with the highest and average purchase frequency during the x-mas marketing activities

e. What is the total purchase amount by each category? The highest spend is coming from clients whose frequency is between 17 and 23, followed by above 23 and lastly 16 and below.

-- Calculate by region only

a. For purchase frequency group B: South region has the highest total spend of 23,950, followed by North with 13,959 then lastly West with 12,920


b. For purchase frequency group A: North region has the highest total spend of 9,259, followed by South with 2,490 then lastly West with 1,240


c. For purchase frequency group C: West region has the highest total spend of 25,150, followed by South with 5,660 then lastly North with 4,750


## 📊 Conclusion
This analysis shows that age, loyalty, and purchase frequency play key roles in customer purchasing behavior. Insights from this project could help businesses:
Segment customers effectively

Target marketing campaigns toward high-value groups

Increase revenue by focusing on both loyal and average-frequency clients



