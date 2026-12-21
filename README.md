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
