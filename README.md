# Beginner SQL Sales Analysis Project

## Project Overview
This beginner-friendly portfolio project uses SQL to explore a sample sales dataset and answer business questions about sales performance, products, regions, customers, monthly trends, and discounts.

## Tools
- MySQL 8+ (SQL script uses MySQL syntax)
- CSV dataset
- GitHub for portfolio sharing

## Files
- `data/sales_data.csv` — sample sales records for practice
- `sql/sales_analysis_queries.sql` — table setup and analysis queries
- `project_summary.md` — project goals, workflow, and questions

## Dataset
The dataset contains 60 sample order rows across 2025. It includes order date, customer, region, product, category, quantity, unit price, discount, net unit price, and sales amount.

**Note:** This is fictional practice data created for learning and portfolio demonstration, not real company data.

## How to Run
1. Install or open a MySQL 8+ environment.
2. Run the `CREATE DATABASE`, `USE`, and `CREATE TABLE` commands at the top of `sql/sales_analysis_queries.sql`.
3. Import `data/sales_data.csv` into the `sales` table. Map the CSV columns to the matching table columns and skip the header row.
4. Run the queries in the SQL file one at a time.
5. Save screenshots of query results if you want to add visuals to your GitHub README.

## Business Questions
- What are total sales and units sold?
- Which region generates the most sales?
- Which product category performs best?
- Which products are the top sellers?
- How do sales change month by month?
- Which customers contribute the most sales?
- How do discount levels relate to sales?
- Are there missing or invalid values in the dataset?

## Skills Demonstrated
- SELECT, WHERE, ORDER BY
- Aggregate functions: COUNT, SUM
- GROUP BY
- Date formatting and monthly grouping
- Data quality checks
- Business-focused analysis

## Project Status
SQL script and practice dataset are included. Query results and screenshots can be added after running the project in a SQL environment.
