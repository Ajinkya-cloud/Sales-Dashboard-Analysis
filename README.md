# Sales Dashboard Analysis | Power BI, Excel

## Project Overview
This project delivers an end-to-end **Sales Dashboard Analysis** designed to evaluate overall sales performance, profitability, and customer purchasing trends. Built with Power BI and Excel—and backed by Power Query, DAX, and SQL—the solution transforms raw transactional data into an interactive, executive-ready business intelligence report that supports data-driven decision-making.

---

## Tech Stack
- **Power BI Desktop** — Data modeling, interactive visualizations, and dynamic business reporting
- **Microsoft Excel** — Source dataset storage, initial data exploration, and ad-hoc validation
- **Power Query (M)** — ETL pipeline for data ingestion, cleaning, and transformation
- **DAX (Data Analysis Expressions)** — Custom calculated measures and time-intelligence metrics
- **SQL** — Independent data validation, KPI verification, and analytical querying

---

## KPIs Tracked
| KPI | Description |
| :--- | :--- |
| **Total Sales** | Total revenue generated across all completed orders |
| **Total Profit** | Net profit earned after accounting for costs and discounts |
| **Profit Margin %** | Ratio of Total Profit to Total Sales (`Total Profit / Total Sales`) |
| **Total Orders** | Count of distinct customer orders placed |
| **Total Quantity Sold** | Sum of all product units sold |
| **Average Order Value (AOV)** | Average revenue generated per order (`Total Sales / Total Orders`) |
| **YoY Growth %** | Year-over-Year percentage change in Sales and Profit |
| **Unique Customers** | Count of distinct customers who placed at least one order |

---

## Data Preparation & Cleaning Steps
1. **Data Ingestion:** Loaded raw sales, customer, product, and order records from Excel/CSV files into Power BI via Power Query.
2. **Duplicate & Null Handling:** Removed duplicate order line items and handled missing or null values in customer, region, and category fields.
3. **Data Type Standardization:** Formatted currency columns (`Sales`, `Profit`), numeric quantities (`Quantity`), and date fields (`Order Date`, `Ship Date`).
4. **Column Transformations:** Trimmed extra whitespace, standardized text casing for `Region`, `Category`, and `Sub-Category`, and derived calendar attributes (Year, Quarter, Month).
5. **Star Schema & Calendar Table:** Built a dedicated `Date` table marked as a date table and established one-to-many relationships with the `Sales` fact table to support accurate DAX time-intelligence calculations.

---

## Dashboard Design
The Power BI report is structured for intuitive, dynamic business reporting:
- **KPI Cards:** Top-level summary cards displaying **Total Sales**, **Total Profit**, **Profit Margin %**, **Total Orders**, **Total Quantity Sold**, **Average Order Value**, **YoY Growth %**, and **Unique Customers**.
- **Interactive Slicers:** Filter controls for **Year / Date Range**, **Region**, **Category**, **Sub-Category**, and **Customer Segment** to dynamically slice all visuals.
- **Trend & Performance Charts:**
  - Monthly and Year-over-Year Sales & Profit trend line/area charts
  - Category and Sub-Category profitability bar/column charts
  - Regional sales and profit breakdown maps and matrices
  - Top Customers ranking table by Total Sales and Profit

---

## Key Visual Insights
- **Profitability vs. Volume:** Identifies high-revenue categories and sub-categories that carry low or negative profit margins, highlighting opportunities for pricing or discount optimization.
- **Seasonal & Monthly Trends:** Reveals peak sales months and YoY growth trajectories to assist with inventory planning and revenue forecasting.
- **Regional Performance:** Pinpoints top-performing regions and underperforming markets requiring targeted sales strategies.
- **Customer Concentration:** Highlights top revenue-generating customers and repeat purchasing patterns to inform retention and loyalty initiatives.

---

## Setup Instructions
Follow these steps to load the dataset and build or open the Power BI report:

1. **Clone or Download the Repository:**
   Download the repository files or clone it locally using Git.
2. **Prepare the Dataset:**
   - Open your sales dataset in **Microsoft Excel** (ensure columns include `Order ID`, `Order Date`, `Customer ID`, `Customer Name`, `Region`, `Category`, `Sub-Category`, `Sales`, `Profit`, and `Quantity`).
3. **Load Data into Power BI Desktop:**
   - Open **Power BI Desktop** and select **Get Data > Excel Workbook** (or **Text/CSV**).
   - Select your dataset and click **Transform Data** to open **Power Query Editor**.
   - Apply the cleaning steps (remove duplicates, set data types, and verify column names). Click **Close & Apply**.
4. **Create the Date Table & Relationships:**
   - Create a `Date` table covering the full range of `Order Date` values and link `'Date'[Date]` to `'Sales'[Order Date]` in **Model View**.
5. **Add DAX Measures:**
   - Open `dax_measures.dax` from this repository and copy the measures into your Power BI model (**Home > New Measure**).
6. **Build or Open the Report:**
   - If opening an existing `.pbix` file, update the data source path under **Transform Data > Data source settings** and click **Refresh**.
   - Otherwise, place KPI cards, slicers, and trend/category visuals on the canvas using the imported DAX measures.
7. **Validate with SQL (Optional):**
   - Run the queries in `sql_queries.sql` against your relational database to cross-check KPI totals, category profitability, regional metrics, monthly trends, and top customers.

---

## Repository Contents
- `README.md` — Project documentation and setup guide
- `dax_measures.dax` — Reusable DAX formulas for core sales, profitability, customer, and YoY KPIs
- `sql_queries.sql` — SQL validation queries for KPIs, category/sub-category profitability, regional performance, monthly trends, and top customers
