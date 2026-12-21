<div align="center">

# 💰 Unlocking Revenue: Regional Sales Pipeline Bottleneck Analysis

### 📊 Sales Performance • 🚫 Cancellations & Returns • 🧑‍💼 Agent Performance

<img src="https://img.shields.io/badge/SQL-SQLite_Analysis-003B57?style=for-the-badge&logo=sqlite&logoColor=white">
<img src="https://img.shields.io/badge/EXCEL-Interactive_Dashboard-217346?style=for-the-badge&logo=microsoftexcel&logoColor=white">
<img src="https://img.shields.io/badge/DATASET-50,000_Orders-0078D4?style=for-the-badge">
<img src="https://img.shields.io/badge/FY-2025-ED1C24?style=for-the-badge">
<img src="https://img.shields.io/badge/QUERIES-7_Business_Questions-F2C811?style=for-the-badge&logoColor=black">

**🗂️ Raw Sales Data → 🧮 SQL Analysis → 📈 Business KPIs → 🔍 Bottleneck Diagnosis → 💡 Better Decisions**

</div>

---

## 📑 Table of Contents

- [✨ Project Overview](#-project-overview)
- [🎯 Business Objectives](#-business-objectives)
- [🖼️ Dashboard Preview](#️-dashboard-preview)
- [📌 Key Metrics & Findings](#-key-metrics--findings)
- [🌟 Key Features](#-key-features)
- [🗃️ Data & Data Structure](#️-data--data-structure)
- [🧹 Analysis Workflow](#-analysis-workflow)
- [🧮 SQL Queries](#-sql-queries)
- [🎛️ Filters & Interactivity](#️-filters--interactivity)
- [🛠️ Tools & Technologies](#️-tools--technologies)
- [▶️ How to Use](#️-how-to-use)
- [📁 Project Structure](#-project-structure)
- [🧠 Skills Demonstrated](#-skills-demonstrated)
- [💡 Business Questions Answered](#-business-questions-answered)
- [✅ Suggested Action Plan](#-suggested-action-plan)
- [🚀 Future Improvements](#-future-improvements)
- [👩‍💻 Author](#-author)

---

## ✨ Project Overview

**Unlocking Revenue** is a SQL-driven business intelligence project that analyses **50,000 sales transactions from FY 2025** across four regions (East, North, South, West) to find where the sales pipeline is leaking revenue. It combines **SQL analysis**, an **interactive Excel dashboard**, and a written **Executive Summary** so that decision-makers can move from raw orders to clear actions.

Out of **$18.60M gross sales**, about **$3.95M (21.23%)** is lost to cancelled and returned orders. This project pinpoints *where*, *why*, and *who* is behind that loss.

The project is organized into three main deliverables:

| # | Deliverable | Purpose |
|---|---|---|
| 1 | 🧮 **SQL Analysis** (`SalesBottleneck.sql`) | Seven queries answering core business questions on trends, loss, AOV, agents, and returns |
| 2 | 📊 **Excel Dashboard** (`BottleneckDashboard.xlsx`) | Interactive KPIs, region vs category heatmap, and bottleneck snapshot |
| 3 | 📝 **Executive Summary** (`ExecutiveSummary.txt`) | Headline KPIs, diagnostic insights, and a suggested action plan |

> 💡 **Main Dashboard File:** `BottleneckDashboard.xlsx`

---

## 🎯 Business Objectives

- 📉 Identify the **regions and products** where revenue is being lost the most.
- 🚫 Measure **cancellation and return rates** by region.
- 🧑‍💼 Find out whether **specific sales agents** are linked to more cancellations.
- 🛒 Understand **category contribution and average order value (AOV)** to spot promotion opportunities.
- 🔁 Detect **customers with repeated returns** and see whether dissatisfaction is concentrated in a region.
- 📅 Track the **monthly sales trend** and prepare for peak and trough periods.
- 💡 Turn findings into a **clear, prioritized action plan**.

---

## 🖼️ Dashboard Preview

### 📊 Sheet: Dashboard

The Dashboard sheet is the main view of the workbook, titled *"Unlocking Revenue: Regional Sales Pipeline Bottleneck Dashboard (2025)"*.

**Key elements:**
- 🎛️ Dropdown filters for **Region**, **Category**, and **SalesAgent**
- 🔢 KPI cards for **Total Completed Sales**, **Total Cancellations**, **Average Order Value**, and **Most Returned Product**
- 🔥 **Region vs Category completed sales heatmap** (USD) with region and category totals
- 🚨 **SQL Pipeline Bottleneck Snapshot** listing the key problem areas and their impact
- 📊 Two charts for visual comparison

**What you can learn here:**
- Which region and category combinations generate the most completed sales
- Where the biggest bottlenecks sit (products, regions, and agents)
- How KPIs change when you filter by region, category, or agent

### 🗂️ Supporting Sheets

| Sheet | Contents |
|---|---|
| 📋 **RawData** | All 50,000 transactions from `RegionalSales2025.csv` |
| 🧮 **Calc_Model** | Calculation layer that feeds the dashboard KPIs, heatmap, and filters |
| 🧾 **SQL_Analysis_Results** | Output tables of the SQL queries |
| 🔁 **Q7_Return_Customers** | 705 customers with 3 or more returns |

---

## 📌 Key Metrics & Findings

### 🔢 Headline KPIs

| Metric | Value |
|---|---|
| 🧾 **Total Orders** | 50,000 |
| ✅ **Completed Sales** | $14,649,274.75 (39,788 orders, 79.58%) |
| 🚫 **Cancellations** | 4,800 orders (9.60%) |
| 🔁 **Returns** | 5,412 orders (10.82%) |
| 📉 **Revenue Lost** | $3,949,111.45 of $18,598,386.20 gross (21.23%) |
| 🛒 **Completed AOV** | $368.18 |
| 📦 **Most Returned Product** | Air Fryer XL (Home Appliances), 708 returns, $295,183.50 |
| 📅 **Peak vs Trough Month** | 2025-11 ($1,625,403.70) vs 2025-02 ($957,891.50) |

### 🌍 Regional Loss Rate

| Region | Total Orders | Cancelled % | Returned % | Combined Loss % |
|---|---:|---:|---:|---:|
| 🔴 **South** | 9,507 | 21.86% | 24.45% | **46.30%** |
| 🟠 North | 12,114 | 12.01% | 10.54% | 22.55% |
| 🟡 East | 13,348 | 5.07% | 7.00% | 12.07% |
| 🟢 West | 15,031 | 3.93% | 5.83% | 9.76% |

### 🚨 Top 3 Revenue-Loss Region/Product Combinations (all in South)

| # | Product | Category | Lost Orders | Revenue Lost |
|---|---|---|---:|---:|
| 1 | Smart LED TV 43" | Electronics | 393 | $221,193.00 |
| 2 | Ergonomic Mesh Chair | Furniture | 224 | $163,631.80 |
| 3 | Air Fryer XL | Home Appliances | 391 | $159,516.75 |

### 🛒 Category Performance

| Category | Completed Sales | Share | Completed AOV |
|---|---:|---:|---:|
| Electronics | $4,721,214.10 | 32.23% | $502.47 |
| Home Appliances | $3,288,418.95 | 22.45% | $390.64 |
| Furniture | $2,585,602.70 | 17.65% | $490.72 |
| Apparel | $2,211,706.90 | 15.10% | $252.94 |
| Office Supplies | $1,842,332.10 | 12.58% | $231.42 |

### 🧑‍💼 Agent Insights

- Cancellation rates vary nearly **8.4x** across the 12-agent roster.
- **Rahul Menon (South)** has the highest cancellation rate at **29.10%** (921 of 3,165 orders).
- Other agents with high cancellation rates: Arjun Reddy (18.37%), Divya Iyer (18.12%), and Siddharth Rao (16.49%).
- **Top agents by completed revenue:** Vikram Joshi (West, $1.96M), Sneha Patel (West, $1.94M), Aarav Mehta (East, $1.80M), Priya Nair (East, $1.51M), and Ananya Verma (North, $1.35M).

### 🔁 Customer Dissatisfaction

Of **705 customers with 3 or more returns**, the concentration is clearly in the South:

| Region | Repeat-Return Customers | Share |
|---|---:|---:|
| South | 301 | 42.7% |
| North | 195 | 27.7% |
| East | 116 | 16.5% |
| West | 93 | 13.2% |

The top chronic returner is **CUST-2272 (South)** with 28 returns totaling $12,018.30.

*Interactive selections in the dashboard may change the displayed results.*

---

## 🌟 Key Features

- 🧮 **Seven SQL queries** covering trend, loss, AOV, agents, category share, and return behaviour.
- 📊 **Interactive Excel dashboard** with Region, Category, and SalesAgent filters.
- 🔥 **Region vs Category heatmap** for quick spotting of strong and weak areas.
- 🚨 **Bottleneck snapshot** that highlights the most critical problem areas.
- 🔁 **Repeat-return customer list** for targeted customer-success action.
- 📝 **Executive Summary** with insights and a prioritized action plan.
- 🧾 **Fully reproducible**: raw data, SQL, and results are all included.

---

## 🗃️ Data & Data Structure

The source data is stored in **`RegionalSales2025.csv`** (50,000 rows, FY 2025) and loaded into a SQLite table named `regional_sales`.

| Column | Description |
|---|---|
| `OrderID` | Unique order identifier (e.g. ORD-000001) |
| `Date` | Order date |
| `CustomerID` | Customer identifier (e.g. CUST-1931) |
| `Region` | East, North, South, or West |
| `ProductName` | Product ordered |
| `Category` | Electronics, Home Appliances, Furniture, Apparel, or Office Supplies |
| `Quantity` | Units ordered |
| `UnitPrice` | Price per unit |
| `TotalAmount` | Order value (Quantity × UnitPrice) |
| `OrderStatus` | Completed, Cancelled, or Returned |
| `SalesAgent` | Agent handling the order |

**Why this matters:**
- 🧩 One clean transaction table keeps every query simple and consistent.
- 🔎 `OrderStatus` makes it easy to separate completed sales from lost revenue.
- 🧑‍💼 Agent, region, and product fields allow loss to be traced to its source.

---

## 🧹 Analysis Workflow

1. 📥 **Import** `RegionalSales2025.csv` into SQLite as the `regional_sales` table.
2. 🧮 **Query** the data with seven SQL queries (see below).
3. 📋 **Export** the query results to the `SQL_Analysis_Results` and `Q7_Return_Customers` sheets.
4. 🧮 **Build the calculation model** (`Calc_Model`) that feeds the dashboard.
5. 📊 **Design the dashboard** with KPI cards, heatmap, snapshot, and charts.
6. 🎛️ **Add dropdown filters** for Region, Category, and SalesAgent.
7. 📝 **Summarize** insights and actions in the Executive Summary.

---

## 🧮 SQL Queries

| # | Business Question | Key Technique |
|---|---|---|
| 1 | Monthly sales trend across all regions | `strftime`, conditional `SUM`, `GROUP BY` |
| 2 | Percentage of cancelled and returned orders per region | Conditional aggregation, `ROUND` |
| 3 | Top 3 region/product combinations by revenue loss | `WHERE`, `GROUP BY`, `ORDER BY`, `LIMIT` |
| 4 | Average order value (AOV) by product category | `AVG(CASE WHEN ...)` |
| 5 | Top 5 sales agents by completed revenue | Aggregation with completion rate |
| 6 | Category-wise sales and contribution to grand total | Window function `SUM() OVER ()` |
| 7 | Customers with 3 or more returns | `GROUP BY` with `HAVING COUNT(*) >= 3` |

---

## 🎛️ Filters & Interactivity

- 🎛️ **Dropdown filters:** Select Region, Category, or SalesAgent to dynamically filter the KPIs, matrix, and charts.
- 🔥 **Heatmap:** Compare completed sales across region and category at a glance.
- 🚨 **Snapshot table:** See the key bottleneck areas with their impact in one place.
- 🔄 **Reset:** Set the filters back to **All** to return to the full view.

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| **SQL (SQLite 3)** | Data querying and business analysis |
| **Microsoft Excel** | Interactive dashboard, calculation model, and charts |
| **CSV** | Source dataset format |
| **Plain Text / Markdown** | Executive Summary and project documentation |

---

## ▶️ How to Use

### 💻 Requirements

- Microsoft Excel (to open the dashboard)
- SQLite 3 or any SQLite client (to re-run the queries)
- `BottleneckDashboard.xlsx`

### 🚀 Steps

1. Download or clone this project repository.
2. Open `BottleneckDashboard.xlsx` in Excel.
3. Start on the **Dashboard** sheet to review the main KPIs and bottleneck snapshot.
4. Use the **Region**, **Category**, and **SalesAgent** dropdowns to focus on specific segments.
5. Explore **SQL_Analysis_Results** and **Q7_Return_Customers** for detailed outputs.
6. To re-run the analysis, import `RegionalSales2025.csv` into SQLite as `regional_sales` and run `SalesBottleneck.sql`.

### 💡 Tips

- Set all filters to **All** to see the overall picture first.
- Filter by **South** to see how the bottleneck region compares with the rest.
- Read `ExecutiveSummary.txt` for the full story in a few minutes.

---

## 📁 Project Structure

```text
📦 Sales-Bottleneck
│
├── 📊 BottleneckDashboard.xlsx       # Interactive Excel dashboard
├── 🧮 SalesBottleneck.sql            # 7 SQL queries (SQLite)
├── 🗂️ RegionalSales2025.csv          # Source dataset (50,000 orders)
├── 📝 ExecutiveSummary.txt           # Key insights and action plan
└── 📄 README.md                      # Project documentation
```

---

## 🧠 Skills Demonstrated

- 🧮 SQL querying (aggregation, conditional logic, window functions, `HAVING`)
- 📊 Excel dashboard design and calculation modelling
- 🔍 Root-cause and bottleneck analysis
- 🌍 Regional and category performance analysis
- 🧑‍💼 Sales agent performance analysis
- 🔁 Customer return-behaviour analysis
- 📈 KPI creation and trend analysis
- 📝 Executive-level reporting and storytelling
- 💡 Turning data into actionable recommendations

---

## 💡 Business Questions Answered

- ❓ Which region is underperforming, and why?
- ❓ Are certain sales agents associated with more cancellations?
- ❓ Which products and regions lose the most revenue?
- ❓ Which category needs promotion or improvement?
- ❓ Is customer dissatisfaction concentrated in a particular region?
- ❓ How does the monthly sales trend look, and when are the peak and trough?
- ❓ Who are the top-performing agents?

---

## ✅ Suggested Action Plan

1. 🚚 **Audit South region logistics and pre-shipment QA** (immediate priority): review carrier SLAs, transit damage, and stockout cancellations, starting with Smart LED TV 43" and Air Fryer XL.
2. 🧑‍🏫 **Targeted agent coaching and order verification**: coach Rahul Menon and Siddharth Rao on order qualification, add inventory-lock confirmation, and pair them with top mentors (Vikram Joshi, Sneha Patel, Aarav Mehta).
3. 🔁 **Repeat-return customer programme**: reach out to the 301 high-frequency South return accounts with surveys and revised return-eligibility guardrails where abuse is detected.
4. 📦 **Category mix and Q4 readiness**: launch bundles for Office Supplies and multi-buy promos for Apparel to lift AOV, and pre-position South and North inventory ahead of the Oct–Dec demand spike.

---

## 🚀 Future Improvements

- 🔄 Connect the dashboard to a live database for automatic refresh
- 📱 Rebuild the dashboard in Power BI for richer interactivity
- 🔔 Add alerts for loss-rate thresholds by region and agent
- 📈 Add sales and return forecasting
- 🧠 Build a predictive model for high-risk orders and customers
- 🌐 Publish the dashboard for easy team sharing

---

## 👩‍💻 Author

<div align="center">

### 🌟 Aastha Chodvadiya

**Power BI Dashboard Developer**

`📊 Power BI` · `📈 Data Analytics` · `🧮 DAX` · `🧹 Power Query`

**Project File:** `BottleneckDashboard.xlsx`

</div>

---

<div align="center">

### 💰 Turn sales data into meaningful business insights. 🚀

**📊 Sales • 🚫 Cancellations • 🔁 Returns**

</div>
