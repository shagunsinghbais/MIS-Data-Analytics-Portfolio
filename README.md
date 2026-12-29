# MIS & Data Analytics Portfolio — Shagun Singh Bais

Aspiring **MIS Executive & Junior Data Analyst** skilled in **Advanced Excel, SQL (MySQL 8.0), Power Query, Data Reconciliation, and KPI Dashboarding**.

---

## Featured Projects

### 1. Superstore Executive MIS & Profitability Dashboard *(Advanced Excel)*
- **File:** `Superstore_MIS_System.xlsx`
- **Dataset:** 9,994 order line items (2014–2017)
- **Tools:** Excel Tables, PivotTables, PivotCharts, Slicers, Text to Columns (MDY), `IF`, `IFERROR`, `YEAR`, `TEXT`
- **What I Built:**
  - Standardized mixed US/India date formats (`MM/DD/YYYY` → `DD-MM-YYYY`) and audited multi-column duplicates while preserving valid multi-item orders.
  - Engineered 5 dynamic helper columns (`Year`, `Month`, `Shipping_Days`, `Profit_Margin_%`, `Order_Health`) to flag **Loss-Making**, **High Discount Risk (≥30%)**, and **Delayed Ship (>5 days)** orders.
  - Built an interactive 2×2 executive dashboard with **4 PivotCharts**, **3 cross-connected Slicers** (`Year`, `Region`, `Segment`), and live KPI cards.
- **Key Findings:**
  - **Total Sales:** `$2,297,200.86` | **Total Profit:** `$286,397.02` (**12.5% margin**)
  - **3 Loss-Making Sub-Categories:** `Tables` (-$17,725), `Bookcases` (-$3,473), `Supplies` (-$1,189)

  - ![Superstore Executive MIS Dashboard](Superstore_Dashboard.png)

---

### 2. Olist E-Commerce Sales, Delivery SLA & Retention Analysis *(MySQL 8.0)*
- **File:** `olist_analysis.sql`
- **Scale:** **448,369 rows** across **5 relational tables** (`orders`, `order_items`, `customers`, `products`, `payments`)
- **SQL Skills:** `LOAD DATA LOCAL INFILE`, Data Quality Audit, Multi-table `JOIN`s, `CTE`s, `CASE WHEN`, `STR_TO_DATE`, `DATEDIFF`, Window Functions (`LAG`, `DENSE_RANK`, `SUM() OVER`)
- **Key Metrics & Insights:**
  - **Delivered Orders:** `96,478` | **Unique Customers:** `93,358` | **Gross Revenue:** `15.42M` | **AOV:** `159.83`
  - **Retention Gap:** **97.00% (`90,557`)** one-time buyers vs only **3.00% (`2,801`)** repeat customers.
  - **Delivery SLA Issues:** Highest late-delivery rate in **MA (19.67%)**; largest late volume in **RJ (1,664 late orders of 12,350)**; slowest avg delivery in **PA (23.7 days)**.
- **Recommendations:** Revisit carrier SLAs for **RJ, MA, CE, BA**, and launch post-delivery retention campaigns to lift repeat buyers.

---

### 3. Order vs Invoice Reconciliation Tracker *(Excel MIS)*
- **File:** `Order_Invoice_Reconciliation.xlsx`
- **Tools:** `INDEX-MATCH`, `COUNTIF`, `SUMIF`, `IFERROR`, Nested `IF`, Charts
- **What I Built:**
  - Automated reconciliation comparing **30 orders (`4,17,400`)** against billing records to detect **Missing Invoices (`3`)**, **Amount Mismatches (`4`)**, **Duplicate Invoices (`1`)**, **Orphan Invoices (`1`)**, and **Delayed Billing (`>5 days`: `4`)**.
  - Built an executive Summary sheet showing exact net variance (`-800`) and status breakdown chart.

---

## Technical Skills
- **Excel:** PivotTables, Slicers, Power Query, `INDEX-MATCH` / `VLOOKUP`, `SUMIFS`, `COUNTIFS`, `IFERROR`, Conditional Formatting, Data Cleaning & Reconciliation
- **SQL (MySQL 8.0):** Multi-table Joins, Subqueries, CTEs, Window Functions (`LAG`, `DENSE_RANK`, `SUM() OVER`), Data Quality Audits
- **Core Strengths:** MIS Reporting, KPI Tracking, Operational Reconciliation, Data Accuracy

---

## Contact
- **GitHub:** https://github.com/shagunsinghbais/MIS-Data-Analytics-Portfolio
