<div align="center">

# 🛒 Retail Sales Data Warehouse (`Retail_Sales_DWH`)

### HCL Hackathon • Day 01 • End-to-End ETL, Star Schema, SQL Analytics & BI Dashboard

![Python](https://img.shields.io/badge/Python-3.10+-3776AB?style=for-the-badge&logo=python&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-CTEs%20%26%20Window%20Functions-00758F?style=for-the-badge)
![Excel](https://img.shields.io/badge/Excel%20%2F%20Power%20BI-Dashboard-217346?style=for-the-badge&logo=microsoftexcel&logoColor=white)
![Validation](https://img.shields.io/badge/Data%20Quality-7%2F7%20Checks%20Passed-2ea44f?style=for-the-badge)

*Turning messy retail CSV files into a clean, validated, analytics-ready star schema data warehouse.*

</div>

---

## 📊 Executive KPI Snapshot

| Metric | Value | Notes |
| :--- | ---: | :--- |
| **Total Revenue (`net_sales`)** | `103,905,959.15` | Matches cleaned CSV & `Fact_Sales` |
| **Distinct Transactions** | `4,705` | Across `4,706` fact line rows |
| **Total Units Sold** | `16,451` | Across `40` products & `5` stores |
| **Average Transaction Value** | `22,084.16` | Computed via `COUNT(DISTINCT transaction_id)` |
| **Raw → Loaded Reconciliation** | `5,060 = 59 + 295 + 4,706` | `59` duplicates + `295` rejected + `4,706` loaded |
| **Integrity Checks** | `7 / 7 PASS` | `0` duplicates, `0` orphans, `0` calc mismatches |

---

## 🏗️ Pipeline Architecture

```text
┌──────────────────┐     ┌─────────────────────────┐     ┌──────────────────────┐
│  SOURCE CSVs     │     │      PYTHON ETL         │     │   STAGING / CLEAN    │
│  customers.csv   │────▶│  01_profile.py          │────▶│  data/clean/*.csv    │
│  products.csv    │     │  02_clean.py            │     │  sales_rejected.csv  │
│  stores.csv      │     │  • dedupe & validate    │     └──────────┬───────────┘
│  sales.csv       │     │  • net_sales calc       │                │
└──────────────────┘     │  03_load_dwh.py         │                ▼
                         │  • atomic transaction   │     ┌──────────────────────┐
                         └────────────┬────────────┘     │     MySQL 8 DWH      │
                                      └─────────────────▶│   Retail_Sales_DWH   │
                                                         │  4 Dims + Fact_Sales │
                                                         └──────────┬───────────┘
                                                                    │
                              ┌─────────────────────────────────────┴──────────────────┐
                              ▼                                                        ▼
                 ┌─────────────────────────┐                              ┌─────────────────────────┐
                 │       VALIDATION        │                              │        REPORTING        │
                 │  05_validate.py         │─────────────────────────────▶│  15 SQL Queries         │
                 │  • V1–V5 integrity      │                              │  Excel Dashboard        │
                 │  • row reconciliation   │                              │  Power BI Guide (DAX)   │
                 └─────────────────────────┘                              └─────────────────────────┘
```

---

## 👥 Team & Ownership

| Member | Name | GitHub | Role & Key Deliverables |
| :---: | :--- | :--- | :--- |
| **Member 1** | **Palanikumar Reddy** | [@Palani007-BTECHN](https://github.com/Palani007-BTECHN) | **Data Exploration & Cleaning** — `00_generate_data.py`, `01_profile.py`, `02_clean.py`, profiling report, cleaned & rejected CSVs |
| **Member 2** | **Madde Pavan** | [@PavanReddy00110](https://github.com/PavanReddy00110) | **Warehouse Design & Load** — `01_create_schema.sql`, `03_load_dwh.py`, `07_diagrams.py`, architecture & star schema diagrams |
| **Member 3** | **G Chanikya** | [@chanikyagunji](https://github.com/chanikyagunji) | **SQL Analysis & Validation** — `02_business_analysis.sql`, `03_validation_queries.sql`, `04_run_sql.py`, `05_validate.py`, quality report |
| **Member 4** | **K Balaram** | [@balaramk1604](https://github.com/balaramk1604) | **Dashboard & Documentation** — `06_dashboard.py`, Excel dashboard, PNG preview, `PowerBI_Guide.md`, `README.md`, `run_all` scripts |

---

## 🗄️ Warehouse Schema (`Retail_Sales_DWH`)

| Table | Type | Rows | Grain / Key Notes |
| :--- | :--- | ---: | :--- |
| `Dim_Customer` | Dimension | `200` | SCD Type 2 ready (`effective_date`, `end_date`, `is_current`) |
| `Dim_Product` | Dimension | `40` | Unique `product_id`, standardized categories & suppliers |
| `Dim_Store` | Dimension | `5` | Unique `store_id` (Chennai, Mumbai, Bengaluru, Hyderabad, Delhi) |
| `Dim_Date` | Dimension | `731` | Daily calendar for `2024–2025` (`date_key = yyyymmdd`) |
| `Fact_Sales` | Fact | `4,706` | One row per product line; `UNIQUE(transaction_id, line_number)` |

---

## 🚀 Quick Start (Setup & Full Run)

### 1. Prerequisites
* **Python 3.10+** and **MySQL 8.0**
* Start MySQL (on WSL/Linux): `sudo service mysql start`

### 2. Navigate & Activate Environment
```bash
cd retail_dwh
python3 -m venv venv && source venv/bin/activate
pip install -r requirements.txt
```

### 3. Run the Entire Pipeline (One Command)
* **Linux / WSL:**
  ```bash
  MYSQL_PASSWORD=YOUR_REAL_PASSWORD bash run_all.sh
  ```
* **Windows:**
  Edit `MYSQL_PASSWORD` inside `run_all.bat` and double-click it.

---

## 🧩 Member-Wise Commands

Run all commands below from inside `retail_dwh/` with `(venv)` active. Replace `YOUR_REAL_PASSWORD` with your actual MySQL root password.

### Member 1 — Palanikumar Reddy (Data Exploration & Cleaning)
```bash
python3 scripts/00_generate_data.py
python3 scripts/01_profile.py
python3 scripts/02_clean.py
cat data/clean/cleaning_log.json
head -n 6 data/clean/sales_clean.csv
head -n 10 data/clean/sales_rejected.csv
```

### Member 2 — Madde Pavan (Warehouse Design & Load)
```bash
export MYSQL_PASSWORD=YOUR_REAL_PASSWORD
python3 scripts/07_diagrams.py
mysql -u root -p"$MYSQL_PASSWORD" < sql/01_create_schema.sql
python3 scripts/03_load_dwh.py
python3 scripts/03_load_dwh.py --incremental
mysql -u root -p"$MYSQL_PASSWORD" -D Retail_Sales_DWH -e "SHOW TABLES; SELECT COUNT(*) AS fact_rows FROM Fact_Sales;"
```

### Member 3 — G Chanikya (SQL Analysis & Validation)
```bash
export MYSQL_PASSWORD=YOUR_REAL_PASSWORD
python3 scripts/04_run_sql.py
python3 scripts/05_validate.py
cat reports/data_quality_report.md
ls reports/query_results/
```

### Member 4 — K Balaram (Dashboard & Documentation)
```bash
export MYSQL_PASSWORD=YOUR_REAL_PASSWORD
python3 scripts/06_dashboard.py
ls -lh reports/Retail_Sales_Dashboard.xlsx reports/dashboard_preview.png docs/PowerBI_Guide.md README.md
bash run_all.sh
```

---

## 📈 Key Business Insights
* **Top Category:** `Electronics` drives **69.07%** of total net revenue (`71.77M`).
* **Top Store:** `Hyderabad Hub` leads with **`22.24M`** in revenue (`Chennai Central` is lowest at `18.57M`).
* **Peak Month:** **August 2024** achieved the highest monthly sales (`5.90M`).
* **Top Product (Units):** `Groceries Item 1` (`506` units sold), followed by `Sports Item 5` (`490` units).
* **Top Customer:** `Rohit Sharma` (`C0056`) with **`1,218,434.49`** in total purchases.

---

## 📂 Project Structure

```text
retail_dwh/
├── data/
│   ├── raw/                      # Source CSVs (customers, products, stores, sales)
│   └── clean/                    # Cleaned CSVs, rejected rows & cleaning_log.json
├── sql/
│   ├── 01_create_schema.sql      # MySQL 8 star schema DDL
│   ├── 02_business_analysis.sql  # 15 business queries (Q48–Q62) + 2 extras
│   └── 03_validation_queries.sql # Automated integrity checks (V1–V5)
├── scripts/
│   ├── 00_generate_data.py       # Synthetic data generator (fixed seed)
│   ├── 01_profile.py             # Raw data profiling
│   ├── 02_clean.py               # Cleaning, dedupe & reconciliation
│   ├── 03_load_dwh.py            # Idempotent transactional MySQL load
│   ├── 04_run_sql.py             # Query runner → CSVs & sql_results.xlsx
│   ├── 05_validate.py            # Automated data quality report
│   ├── 06_dashboard.py           # Excel dashboard & PNG preview generator
│   └── 07_diagrams.py            # Architecture & star schema diagram generator
├── reports/                      # Excel dashboard, SQL results & quality report
├── docs/                         # Diagrams, PowerBI_Guide.md & TEAM_TASKS.md
├── run_all.sh / run_all.bat      # One-click end-to-end pipeline runners
└── README.md
```

---

<div align="center">
  <sub>Built for the <b>HCL Hackathon (Day 01)</b> • Data Engineering & Analytics Track</sub>
</div>
````[cite: 3]
