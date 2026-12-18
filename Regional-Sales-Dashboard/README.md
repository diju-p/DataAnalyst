# Regional Sales Dashboard | SQL, Power BI

Sales analysis across 5 regions (Sep 2024 – Feb 2025) to track sales, returns and regional performance.

## Tools
SQL (PostgreSQL), Power BI, DAX

## What I did
- Joined 3 tables (orders, products, returns; 26,000+ rows) in SQL to build one consistent dataset
- Built 10 KPIs in Power BI with slicers for region, category and month
- Found a ~14% sales drop in the South region after Diwali; other regions stayed stable

## Dashboard
![Dashboard](images/dashboard.png)

## Folder structure
- `data/` raw CSV tables
- `sql/` table creation, joins, analysis queries
- `powerbi/` DAX measures (and the .pbix report once saved here)
- `preview/` HTML preview of the dashboard layout

## How to run
1. Load the CSVs from `data/` (or run `sql/sales_project.sql`) 
2. In Power BI Desktop: Get Data, load the 3 tables, create the relationships and paste the measures from `powerbi/dax_measures.txt`
