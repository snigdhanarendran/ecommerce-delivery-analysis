# E-commerce Delivery and Revenue Analysis

## Goal
I wanted to understand three things about a Brazilian online marketplace:
where the money comes from, how late deliveries affect customers, and how
often people come back to buy again.

## Dataset
I used the [Olist Brazilian E-Commerce](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
dataset from Kaggle.

## Tools
I loaded the data into MySQL with Python, analyzed it using joins, CTEs and
window functions, and built the dashboard in Power BI.

## What I found
- There were 96,470 delivered orders, worth R$13.22M in items (without freight).
- Only 6.77% of them arrived late, but those orders averaged a review score
  of 2.27, compared with 4.29 for orders that weren't late.
- Just 3% of customers ordered more than once.
- Health and beauty earned the most of any category.
- Alagoas (AL), Maranhão (MA) and Sergipe (SE) had the highest late rates.

## Dashboard
![Sales and customers](sales_page.png)

![Delivery](delivery_page.png)

## What I would suggest
- Look at carriers and delivery estimates in the states with the most delays.
- Let customers know early if their order is going to be late.
- Try follow-up offers to bring first-time buyers back.

## What's in this repository
- `load_data.py` loads the CSV files into MySQL.
- `analysis.sql` has the views and the queries behind my findings.
- `ecommerce_dashboard.pbix` is the Power BI dashboard.