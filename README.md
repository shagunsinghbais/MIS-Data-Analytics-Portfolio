# MIS & Data Analytics Portfolio — Shagun Singh Bais

Aspiring **MIS Executive, Reporting Analyst & Junior Data Analyst** with hands-on projects in **Power BI (DAX), MySQL 8.0, Advanced Excel, Data Reconciliation, and Executive KPI Reporting**.

> **Portfolio Highlights:** End-to-end **SQL → Power BI** pipeline on **448,369 rows**, automated **Excel MIS dashboards**, and real-world **reconciliation & data quality audits**.

---

## Project Index

| # | Project | Tool(s) | Scale | Focus |
| :-: | :--- | :--- | :---: | :--- |
| 1 | **Olist E-Commerce Executive Dashboard** | Power BI, DAX, Star Schema | 448,369 rows (5 tables) | KPI Reporting, SLA & Trends |
| 2 | **Olist E-Commerce SQL Analytics** | MySQL 8.0 | 448,369 rows (5 tables) | Joins, CTEs, Window Functions |
| 3 | **Superstore Executive MIS & Profitability Dashboard** | Advanced Excel | 9,994 rows | PivotTables, Slicers, Risk Flags |
| 4 | **Order vs Invoice Reconciliation Tracker** | Excel MIS | 2 relational sheets | Audit, Exceptions & Variance |

---

## 1. Olist E-Commerce Executive Dashboard *(Power BI Desktop + DAX)*
- **File:** [Olist_Executive_Dashboard.pbix](Olist_Executive_Dashboard.pbix)
- **Dataset:** **448,369 rows** across **5 relational tables** (`orders`, `order_items`, `customers`, `products`, `payments`) modeled as a **Star Schema**.
- **What I Built:**
  - Dedicated **`_Measures`** DAX table (`Total Revenue`, `Delivered Orders`, `Unique Customers`, `Avg Order Value`, `Late Orders`, `Late Delivery %`) using `CALCULATE`, `SUMX`, `DISTINCTCOUNT`, and `DIVIDE`.
  - Modern dark-mode executive layout featuring a 5-KPI header strip, **Monthly Revenue Trend**, **Top Categories by Revenue**, **Payment Method Mix** (reconciled to delivered orders only), **Late Delivery % by State**, and an interactive **`customer_state` dropdown slicer**.
- **Cross-Tool Validation (Power BI ↔ MySQL 8.0):**
  - **Total Revenue:** `15.42M` | **Delivered Orders:** `96K` (`96,478`) | **Unique Customers:** `93K` (`93,358`) | **AOV:** `159.83` | **Overall Late Delivery:** `8.11%`
  - **Payment Mix:** Credit Card `78.46%` | Boleto `17.96%` | Voucher `2.22%` | Debit Card

![Olist Power BI Executive Dashboard](olist_powerbi_dashboard.png)

---

## 2. Olist E-Commerce Sales, Delivery SLA & Retention Analysis *(MySQL 8.0)*
- **File:** [olist_analysis.sql](olist_analysis.sql)
- **Database Scale:** **448,369 rows** ingested via `LOAD DATA LOCAL INFILE` (`0` errors, `0` warnings) across 5 tables.
- **SQL Skills Demonstrated:** Data Quality Audits (`GROUP BY HAVING`, `UNION ALL`, `CASE WHEN`), Multi-table `JOIN`s (up to 4 tables), `STR_TO_DATE`, `DATEDIFF`, `COALESCE`, `NULLIF`, **CTEs (`WITH`)**, and **Window Functions** (`LAG()`, `DENSE_RANK() OVER (PARTITION BY ...)`, `SUM() OVER`).
- **Key Findings & Business Recommendations:**
  - **Severe Retention Gap:** **97.00% (`90,557`)** one-time buyers vs only **3.00% (`2,801`)** repeat customers → *Launch post-delivery loyalty & re-engagement campaigns.*
  - **Delivery SLA Breakdown:** Worst late-delivery rate in **MA (`19.67%` late, `21.5` avg days)**; biggest late volume in **RJ (`1,664` late of `12,350` orders, `13.47%`)**; slowest avg delivery in **PA (`23.7` days)** → *Review carrier SLAs and fulfillment hubs in RJ, MA, CE, and BA.*
  - **Headline Metrics:** `96,478` delivered orders | `93,358` unique customers | `15,419,773.75` gross revenue (`13.22M` product + `2.20M` freight) | `159.83` AOV.

---

## 3. Superstore Executive MIS & Profitability Dashboard *(Advanced Excel)*
- **File:** [Superstore_MIS_System.xlsx](Superstore_MIS_System.xlsx)
- **Dataset:** **9,994 order line items** (2014–2017)
- **Tools:** Excel Tables, PivotTables, PivotCharts, Slicers, Text to Columns (`MDY`), `IF`, `IFERROR`, `YEAR`, `TEXT`
- **What I Built:**
  - Standardized mixed US/India date formats (`MM/DD/YYYY` → `DD-MM-YYYY`) and performed multi-column duplicate checks while preserving valid multi-product orders.
  - Engineered 5 dynamic helper columns (`Year`, `Month`, `Shipping_Days`, `Profit_Margin_%`, `Order_Health`) to flag **Loss-Making**, **High Discount Risk (≥30%)**, and **Delayed Ship (>5 days)** orders.
  - Designed an interactive 2×2 dashboard with **4 PivotCharts**, **3 cross-connected Slicers** (`Year`, `Region`, `Segment`), and live KPI cards.
- **Key Findings:**
  - **Total Sales:** `$2,297,200.86` | **Total Profit:** `$286,397.02` (**12.5% margin**)
  - **3 Loss-Making Sub-Categories:** `Tables` (-$17,725), `Bookcases` (-$3,473), `Supplies` (-$1,189)

![Superstore Executive MIS Dashboard](Superstore_Dashboard.png)

---

## 4. Order vs Invoice Reconciliation Tracker *(Excel MIS)*
- **File:** [Order_Invoice_Reconciliation.xlsx](Order_Invoice_Reconciliation.xlsx)
- **Tools:** `INDEX-MATCH`, `COUNTIF`, `SUMIF`, `IFERROR`, Nested `IF`, Charts
- **What I Built:**
  - Automated reconciliation comparing **30 orders (`4,17,400`)** against billing records to catch **Missing Invoices (`3`)**, **Amount Mismatches (`4`)**, **Duplicate Invoices (`1`)**, **Orphan Invoices (`1`)**, and **Delayed Billing (`>5 days`: `4`)**.
  - Built an executive Summary sheet displaying exact net variance (`-800`) and visual status breakdown.

---

## Technical Skills
- **BI & Visualization:** Power BI Desktop, DAX (`CALCULATE`, `SUMX`, `DISTINCTCOUNT`, `DIVIDE`), Star Schema Data Modeling, Interactive Slicers
- **SQL (MySQL 8.0):** Multi-table Joins, Subqueries, CTEs, Window Functions (`LAG`, `DENSE_RANK`, `SUM() OVER`), `LOAD DATA`, Data Quality Audits
- **Advanced Excel:** PivotTables & PivotCharts, Slicers, `INDEX-MATCH` / `VLOOKUP`, `SUMIFS` / `COUNTIFS`, `IFERROR`, Text to Columns, Data Cleaning & Reconciliation
- **Core Strengths:** MIS Reporting, KPI Tracking, Operational Reconciliation, Cross-Tool Data Validation

---

## Contact
- **GitHub:** https://github.com/shagunsinghbais/MIS-Data-Analytics-Portfolio
- **LinkedIn:** *(paste your LinkedIn URL here)*
- **Email:** *(paste your Email here)*
