# Data Cleaning and Transformation Documentation

## 1. Project Overview

The Data Cleaning module is responsible for preparing raw retail datasets for loading into the Retail Sales Data Warehouse.

The module uses Python and Pandas to clean, validate, standardize, and transform customer, product, store, and sales records.

The objective is to improve data quality, eliminate duplicate records, handle missing values, validate business rules, and generate reliable datasets for warehouse loading and business analysis.

## 2. Technologies Used

| Technology | Purpose |
|---|---|
| Python | Data processing and automation |
| Pandas | Data cleaning and transformation |
| NumPy | Numerical operations |
| JSON | Cleaning log generation |
| CSV | Input and output data storage |

## 3. Input Datasets

The cleaning process uses four raw datasets:

- customers.csv
- products.csv
- stores.csv
- sales.csv

These datasets are stored in the raw data directory.

## 4. Customer Data Cleaning

The customer dataset undergoes the following operations:

- Standardization of column names.
- Removal of leading and trailing spaces.
- Email format validation.
- Invalid email values are replaced with NULL while retaining a validation flag.
- Standardization of city and state names.
- Missing state values are derived from city information where possible.
- Registration dates are converted into date format.
- Duplicate customer IDs are identified.
- The preferred record is selected based on email validity, customer name availability, and earliest registration date.
- Missing customer names and locations are replaced with appropriate default values.

**Result:** 215 raw records reduced to 200 unique customer records.

15 duplicate customer records were removed.

## 5. Product Data Cleaning

Product cleaning includes:

- Removal of exact duplicate rows.
- Standardization of product categories.
- Replacement of missing supplier names with Unknown.
- Conversion of unit prices into numeric values.
- Removal of products with invalid or missing unit prices.
- Removal of duplicate product IDs.

**Result:** 41 raw records reduced to 40 products.

## 6. Store Data Cleaning

Store cleaning includes:

- Removal of duplicate store IDs.
- Standardization of city names.
- Standardization of state names.

**Result:** All 5 unique store records were retained.

## 7. Sales Data Cleaning and Transformation

Sales data requires additional validation because it contains transactional information.

### 7.1 Duplicate Removal

Exact duplicate transaction rows are identified and removed.

59 duplicate sales records were removed.

### 7.2 Date Standardization

Transaction dates are parsed using the following supported formats:

- YYYY-MM-DD
- DD-MM-YYYY
- MM/DD/YYYY

Invalid or missing transaction dates are rejected.

### 7.3 Numeric Validation

The following fields are converted into numeric values:

- Quantity
- Unit price
- Discount

### 7.4 Missing Value Handling

The following business rules are implemented:

- Missing unit prices are recovered from the product master when a matching product exists.
- Missing discounts are replaced with zero.
- Missing payment modes are replaced with Unknown.

40 missing unit prices were successfully recovered from the product master.

### 7.5 Business Rule Validation

Sales records are rejected when they contain:

- Missing customer IDs.
- Invalid or missing transaction dates.
- Missing, non-numeric, or non-positive quantities.
- Missing or non-positive unit prices.
- Negative discounts.
- Discounts greater than the gross transaction amount.
- Customer IDs not found in the customer master.
- Product IDs not found in the product master.
- Store IDs not found in the store master.

### 7.6 Net Sales Calculation

Net sales are calculated using:

Net Sales = (Quantity × Unit Price) − Discount

The calculated amount is rounded to two decimal places.

### 7.7 Transaction Line Numbering

Each product line within a transaction receives a sequential line number.

This establishes the transaction-level product line grain for warehouse loading.

## 8. Data Cleaning Results

| Dataset | Raw Records | Final Records |
|---|---:|---:|
| Customers | 215 | 200 |
| Products | 41 | 40 |
| Stores | 5 | 5 |
| Sales | 5,060 | 4,706 |

### Sales Rejection Statistics

| Rejection Category | Records |
|---|---:|
| Exact duplicate lines | 59 |
| Invalid quantities | 110 |
| Invalid discounts | 50 |
| Invalid unit prices | 50 |
| Missing customer IDs | 20 |
| Products not in master | 20 |
| Customers not in master | 20 |
| Stores not in master | 15 |
| Invalid transaction dates | 10 |
| Total rejected or duplicate | 354 |

Note: Each rejected record is assigned its first applicable rejection reason.

## 9. Sales Data Reconciliation

The cleaning pipeline verifies that every raw sales record is accounted for.

Raw Sales = Exact Duplicates + Invalid Records + Clean Records

5,060 = 59 + 295 + 4,706

The script implements an assertion to ensure that this reconciliation is satisfied.

## 10. Generated Output Files

The cleaning process generates the following files inside `data/clean/`:

| File | Description |
|---|---|
| customers_clean.csv | Cleaned customer records |
| customers_duplicates_removed.csv | Removed duplicate customer records |
| products_clean.csv | Cleaned product records |
| stores_clean.csv | Cleaned store records |
| sales_clean.csv | Validated sales records |
| sales_rejected.csv | Duplicate and invalid sales records |
| cleaning_log.json | Cleaning statistics and execution results |

## 11. Execution Instructions

Activate the Python virtual environment:

```bash
source venv/bin/activate
```

Install dependencies if required:

```bash
pip install -r requirements.txt
```

Execute the cleaning script:

```bash
python scripts/02_clean.py
```

The script generates the cleaned CSV files and prints the cleaning statistics.

## 12. Conclusion

The Data Cleaning module successfully transforms raw retail datasets into structured and validated datasets suitable for loading into the Retail Sales Data Warehouse.

The implementation includes duplicate removal, missing-value handling, data standardization, business-rule validation, transaction transformation, and data reconciliation.

The cleaning process improves data consistency and reliability, supporting accurate warehouse operations and downstream business intelligence analysis.
