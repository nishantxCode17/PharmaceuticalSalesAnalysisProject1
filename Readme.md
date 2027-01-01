# Indian Pharmaceutical Market & Pricing Analysis

## Project Overview

An end-to-end data analytics project to evaluate pharmaceutical product distribution, medicine pricing, manufacturer portfolios and product discontinuation patterns in India using Excel, MySQL and Power BI.

## Tools and Technologies

- Microsoft Excel — Data cleaning, validation, formulas and PivotTables
- MySQL — Data querying, aggregation and analytical reporting
- Power BI — DAX measures, interactive dashboards and data visualization

## Dataset

- Source: [A-Z Medicine Dataset of India – Kaggle](https://www.kaggle.com/datasets/shudhanshusingh/az-medicine-dataset-of-india)
- Sample size: 5,000 medicine records
- Cleaned dataset: 12 columns
- Sampling: Random sampling with a fixed random seed of 42

## Project Workflow

1. Data collection and sampling
2. Data cleaning and quality validation in Excel
3. Exploratory data analysis using PivotTables
4. SQL-based analytical queries
5. Interactive Power BI dashboard development
6. Business insight generation

## Key Performance Indicators

| Metric | Result |
|---|---:|
| Total medicines | 5,000 |
| Average pack price | ₹238.27 |
| Median pack price | ₹79.74 |
| Active medicines | 4,845 |
| Discontinued medicines | 155 |
| Discontinued percentage | 3.1% |

## Key Insights

- Medium-priced medicines represent 59.68% of the sample, making them the largest price segment.
- Approximately 96.9% of sampled medicines are listed as active.
- Sun Pharmaceutical Industries leads the sample in listed product count.
- The average pack price is considerably higher than the median, suggesting a right-skewed price distribution.

## Power BI Dashboard

![Dashboard](screenshots/Dashboard.png)

### Dashboard Features

- Four KPI cards
- Medicine price category distribution
- Medicine status distribution
- Top 10 manufacturers by product count
- Top 10 manufacturers by average pack price
- Interactive slicers

## Limitations

The dataset contains catalogue prices and product information, not actual sales transactions, revenue or market share. Prices are per listed pack and may not be directly comparable across different pack sizes. Findings are limited to the selected sample.

## Author

Nishant Maurya

B.Sc. Computer Science | Galgotias University