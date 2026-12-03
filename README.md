# Supply Chain Management - Executive Summary Dashboard

## Project Overview
This project presents an interactive Supply Chain Management Executive Summary
dashboard built using Microsoft Power BI, connected to a SQL database.
It analyzes revenue, profitability, delivery performance, and shipping efficiency
across regions, customer segments, product categories, and ship modes.
It helps decision-makers track supply chain health, spot delivery delays, and
understand which products, regions, and segments drive revenue.

## Project Workflow
1. **Source Data:** Original Excel workbook (`Supply_Chain_Dataset.xlsx`).
2. **CSV Conversion:** Excel data converted into separate CSV files (`Supply_Chain_Management_CSV` folder).
3. **SQL Database:** Tables created using `Supply Chain Management - Tables.sql`, and the CSV files loaded into the database.
4. **KPI Queries:** KPI calculations written in the `Query KPI` SQL file to support Power BI reporting.
5. **Power BI Connection:** SQL database connected to Power BI; data cleaned and modeled using Power Query.
6. **Dashboard:** Measures created in DAX and visuals built in Power BI.

## Tools & Technologies
- Microsoft Excel
- CSV
- SQL
- Microsoft Power BI
- Power Query
- DAX
- Data Visualization
- Data Analysis

## Key Performance Indicators (KPIs)
- Total Revenue: 193.99M
- Gross Margin: 36.17%
- On-Time Delivery: 66.03%
- Fill Rate: 96.88%
- Average Delay Days: 4.29
- Shipping Cost % of Revenue: 0.84%

## Dashboard Features
1. **Top 10 Products by Revenue**
   - Ranks the highest revenue-generating products.
2. **Revenue Share by Region**
   - Shows each region's contribution to total revenue.
3. **Revenue by Customer Segment**
   - Compares Wholesale, Corporate, Retail, and E-commerce revenue.
4. **Delivery Status Mix**
   - Splits orders into On-Time, Slightly Delayed, and Delayed.
5. **Gross Margin % by Category**
   - Compares profitability across product categories.
6. **Average Transit Time by Ship Mode**
   - Compares transit time for Sea, Rail, Road, Air, and Same-day shipping.
7. **Interactive Filters**
   - Customer Region
   - Ship Mode
   - Category
   - Customer Segment

## Key Insights
- Total revenue is 193.99M with a healthy gross margin of 36.17%.
- Gaming Laptop Deluxe (40M) and Business Laptop Basic (32M) are the top
  products, together contributing about 37% of total revenue.
- Asia leads with 39.35% of revenue, followed by Europe (21.79%) and
  North America (21.22%).
- Wholesale is the dominant segment at 134M, roughly 69% of total revenue,
  while E-commerce contributes only about 1M.
- Only 66.03% of orders are delivered on time; 18.66% are slightly delayed
  and 15.31% are delayed, with an average delay of 4.29 days.
- Fill rate is strong at 96.88%, so the main improvement area is delivery
  speed, not stock availability.
- Healthcare has the highest gross margin (39.2%), while Food & Beverage
  has the lowest (35.1%).
- Sea shipping has the longest average transit time (24.47 days), while Air
  (2.50 days) and Road (6.48 days) are much faster.

## Dashboard Preview
![Dashboard Preview](Supply%20Chain%20Management_Executive%20Summary_Preview.png)

## Project Files
| File / Folder | Description |
|---|---|
| `Supply_Chain_Dataset.xlsx` | Original Excel workbook provided as the data source |
| `Supply_Chain_Management_CSV/` | CSV files created from the Excel workbook |
| `Supply Chain Management - Tables.sql` | SQL script to create the database tables |
| `Query KPI - Supply chain Management - power bi support` | SQL queries for KPI calculations used in Power BI |
| `Supply Chain Management - Executive Summary` | Power BI (.pbix) dashboard file |
| `Supply Chain Management_Executive Summary_Preview.png` | Dashboard preview image |

## How to Use
1. Download the Power BI (.pbix) file.
2. Open it using Microsoft Power BI Desktop.
3. Use the Region, Ship Mode, Category, and Customer Segment filters to explore the dashboard.

> The dashboard was built on a local SQL database, so refreshing the data
> requires recreating the database first.

### To recreate the database setup
1. Run `Supply Chain Management - Tables.sql` to create the tables.
2. Load the CSV files from the `Supply_Chain_Management_CSV` folder into the tables.
3. Run the KPI query file to calculate the KPIs.
4. In Power BI, connect to your SQL database and refresh the data.

## Author
**Sayali Karmarkar**
