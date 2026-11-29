
# Amazon E-Commerce Sales & Customer Analysis

## Project Overview
An end-to-end SQL and Python data analytics project exploring
consumer-reported Amazon purchase histories.

The project analyses purchase trends, product performance,
category contribution and respondent-level spending patterns.

## Dataset
Source: Harvard Dataverse
https://doi.org/10.7910/DVN/YGLYDY

The dataset contains approximately 1.85 million purchase records
from 5,027 survey respondents.

Note: This is consumer-reported purchase data, not official
Amazon internal sales or revenue data.

## Tools & Technologies
- Python
- SQL
- DuckDB
- Pandas
- Matplotlib
- Google Colab

## Key Analysis
- Data cleaning and quality checks
- Monthly purchase trend analysis
- Product and category performance
- Customer spending segmentation
- SQL JOINs and CTEs
- Window functions: RANK, NTILE, LAG
- Month-over-month growth analysis

## Key Findings
- Recorded purchase value in the dataset: $44.05 million.
- December 2021 was the highest-value month.
- ABIS_BOOK was the highest-value known product category.
- High-spending respondents accounted for approximately
  72.1% of recorded purchase value.

## Project Structure
- analysis_queries.sql
- outputs/
- visualizations/
- README.md

## Limitations
- Purchase data is self-reported.
- Results represent the dataset sample, not all Amazon customers.
- Missing categories are treated separately.
- Sparse records exist in 2023 and 2024.
- No official Amazon revenue conclusions are made.

## Author
Komal Kumari
B.Tech CSE - Data Science & AI
Techno India University
