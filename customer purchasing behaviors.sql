-- Q1. how many customers does the store have?
SELECT count(distinct user_id) as total_clients FROM _2025_project.`customer purchasing behaviors`;
-- SUMMARY/FINDINGS
-- a. worth noting this dataset has no duplicates
-- b. total of 238 clients purchased from the store

-- Q2. what is the average income for the clients who come to this store?
SELECT 
	round(avg(annual_income),2) as avg_annual_income,
    round(avg(annual_income)/12,2) as avg_monthly_income,
    min(annual_income) as min_annual_income,
    max(annual_income) as max_annual_income
FROM _2025_project.`customer purchasing behaviors`;
-- INSIGHTS
-- a.rounded to 2 decimal places
-- b.the average monthly income is usd 4,783.96 and the average annual income is usd 57,407.56 
-- c. min annual income is usd 30,000 and max annual income is usd 75,000

-- Q3. what is the client average annual income by age?
-- use case statement then
-- use group by
SELECT
	avg(age) as avg_age,
    min(age) as min_age,
    max(age) as max_age
FROM _2025_project.`customer purchasing behaviors`;
-- then
SELECT 
    case
		when age <= 30 then '30 and younger'
        when age <= 40 then '31 -40 years'
        else 'older than 40'
	end as age_group,
    round(avg(annual_income),2) as av_annual_income,
    count(user_id) as client_count
FROM _2025_project.`customer purchasing behaviors`
group by 1;

-- INSIGHTS
-- a. the min age = 22, max = 55 and avg_age is 38
-- b. the age group with the highest purchasing power using annual income is those who are older than 40
-- c. clients who are older than 40 are also the majority who visit this store

-- Q4.what is the average purchase amount by age?
SELECT 
    case
		when age <= 30 then '30 and younger'
        when age <= 40 then '31 -40 years'
        else 'older than 40'
	end as age_group,
    round(avg(annual_income),2) as avg_annual_income,
    round(avg(purchase_amount),2) as avg_purchase_amount,
    count(user_id) as client_count
FROM _2025_project.`customer purchasing behaviors`
group by 1;
-- INSIGHTS
-- a. the age group with the highest average purchase income using annual income is those who are older than 40
-- b. clients who are older than 40 are also the majority who visit this store and have the highest avgerage purchase income

-- Q5. what is the average income and purchase amount by loyalty score?
SELECT 
	min(loyalty_score) as _min,
    max(loyalty_score) as _max,
	round(avg(loyalty_score),2) as _avg 
FROM _2025_project.`customer purchasing behaviors`;
-- then
SELECT 
    case
		when loyalty_score <= 3 then 'low loyalty'
        when loyalty_score between 4 and 7 then 'medium loyalty'
        else 'high loyalty'
	end as loyalty_score,
    round(avg(annual_income),2) as avg_annual_income,
    round(avg(purchase_amount),2) as avg_purchase_amount,
    count(user_id) as client_count
FROM _2025_project.`customer purchasing behaviors`
group by 1;

-- INSIGHTS
-- a. the minimum loyalty score is 3, the maximum loyalty score is 9.5 and the average loyalty score is 6.79
-- b. the higher the loyalty score the higher average income and purchase amount and the lower the loyalty score the lower the income and purchase amount

-- Q6. what is the average income and purchase amount by purchase frequency
			-- a.all
            -- b.by region only
SELECT 
	min(purchase_frequency) as _min,
    max(purchase_frequency) as _max,
    avg(purchase_frequency) as _avg
FROM _2025_project.`customer purchasing behaviors`;
-- then
select
	distinct region
FROM _2025_project.`customer purchasing behaviors`;
-- 'North'
-- 'South'
-- 'West'
-- 'East'
-- then

with data as(
SELECT 
	case
		when purchase_frequency <= 16 then '<=16'
        when purchase_frequency <= 23 then '<=23'
        else '> 23'
	end as purchase_frequency_group,
    round(avg(annual_income),2) as avg_annual_income,
    round(avg(purchase_amount),2) as avg_purchase_amount,
    count(user_id) as client_count
FROM _2025_project.`customer purchasing behaviors`
group by 1
)
select 
	*,
    avg_purchase_amount*client_count as total_spend
From data
;
-- INSIGHTS
-- a. min_pf = 10, max_pf = 28 and avg_pf = 19.79
-- b. the higher the purchase frequency the higher the average income and purchase amount.
-- c. the group that has the highest number of clients are those with a purchase frequency btn 17 and 23, not the highest frequency group
-- d. conclusion: the marketing team should target both the clients with the highest and average purchase frequency during the x-mas marketing activities
-- e. what is the total purchase amount by each category? The highest spend is coming from clients whose frequency is btn 17 and 23, followed by above 23 and lastly 16 and below.


-- b.by region only
with data as(
SELECT 
	case
		when purchase_frequency <= 16 then 'a.<=16'
        when purchase_frequency <= 23 then 'b.<=23'
        else 'c.> 23'
	end as purchase_frequency_group,
    region,
    round(avg(annual_income),2) as avg_annual_income,
    round(avg(purchase_amount),2) as avg_purchase_amount,
    count(user_id) as client_count
FROM _2025_project.`customer purchasing behaviors`
group by 1,2
order by 1
)
select 
	*,
    avg_purchase_amount*client_count as total_spend
From data
;
-- INSIGHTS
-- a. For purchase frequency group B: South region has the highest total spend of 23,950, followed by North with 13,959 then lastly West with 12,920
-- b. For purchase frequency group A: North region has the highest total spend of 9,259, followed by South with 2,490 then lastly West with 1,240
-- c. For purchase frequency group C: West region has the highest total spend of 25,150, followed by South with 5,660 then lastly North with 4,750























