# 👗 Zara Sales Data Analysis (SQL)

A SQL-based exploratory data analysis (EDA) and business analysis project on Zara's product and sales data — covering data cleaning, quality checks, and revenue/sales insights.

![SQL](https://img.shields.io/badge/SQL-T--SQL-blue)
![Status](https://img.shields.io/badge/status-completed-brightgreen)
![License](https://img.shields.io/badge/license-MIT-lightgrey)

## 📁 Repository Structure

```
zara-sales-sql-analysis/
│
├── data/
│   └── Zara_sales_EDA.csv        # Raw dataset (~20,000 product records)
│
├── sql/
│   └── ZARA_ANALYSIS_QUERY.sql   # Data cleaning + business analysis queries
│
├── README.md
├── LICENSE
└── .gitignore
```

## 📊 Dataset Overview

The dataset contains ~20,000 product-level records with the following fields:

| Column | Description |
|--------|--------------|
| `Product_ID` | Unique identifier for each product |
| `Product_Position` | Shelf/display position (e.g., Aisle, End-cap) |
| `Promotion` | Whether the product was under promotion (Yes/No) |
| `Product_Category` | Category of the product (e.g., clothing) |
| `Seasonal` | Whether the product is seasonal (Yes/No) |
| `Sales_Volume` | Units sold |
| `brand` | Brand name |
| `url` | Product URL |
| `name` | Product name |
| `description` | Product description |
| `price` | Product price |
| `currency` | Currency of price |
| `terms` | Product type/term (e.g., jackets, dresses) |
| `section` | Target section (MAN, WOMAN, etc.) |
| `season` | Season associated with product |
| `material` | Material used |
| `origin` | Country of origin/manufacture |

## 🧹 Data Cleaning Process

`sql/ZARA_ANALYSIS_QUERY.sql` performs the following cleaning steps before analysis:

1. **Row count check** — Establish baseline row count before cleaning.
2. **Null identification & removal** — Detect and delete rows with `NULL` values across all key columns.
3. **Blank & negative value checks** — Identify blank string entries and invalid negative/zero values in `Sales_Volume` and `price`.
4. **Distinct value checks** — Review distinct values in categorical columns (`Origin`, `Promotion`, `Seasonal`, `terms`, `section`, `season`, `material`) to catch inconsistent entries or typos.
5. **Duplicate check** — Verify `Product_ID` uniqueness (primary key check).
6. **Whitespace trimming** — Trim extra spaces from `Product_Position`, `url`, `name`, and `description`.
7. **Outlier detection** — Examine top/bottom 10 values for `price` and `Sales_Volume`.
8. **Post-cleaning row count** — Confirm final dataset size after cleaning.

## 🔍 Business Analysis Performed

The analysis section of the script answers key business questions:

- **Total products** and **total/average sales volume**
- **Top 10 best-selling products** by sales volume
- **Sales volume by country of origin** (manufacturer/supplier performance)
- **Product term distribution** (most common clothing types)
- **Sales volume by section** (Man/Woman/etc.)
- **Sales volume by season**
- **Promotion impact on sales**, broken down by origin
- **Most expensive products** by category
- **Revenue by product category** (`price × Sales_Volume`)
- **Revenue by category and origin** combined

## 🛠️ Tools & Techniques

- **SQL** (T-SQL syntax — uses `TOP`, compatible with SQL Server / Azure Data Studio)
- **Techniques:** `DELETE`, `UPDATE`, `TRIM`, `GROUP BY`, `HAVING`, aggregate functions (`SUM`, `AVG`, `COUNT`), `ORDER BY`, multi-column grouping

## 🚀 How to Use

1. Clone this repository:
   ```bash
   git clone https://github.com/<your-username>/zara-sales-sql-analysis.git
   ```
2. Import `data/Zara_sales_EDA.csv` into a SQL Server (or compatible) database as a table named `Zara_sales_EDA`.
3. Run `sql/ZARA_ANALYSIS_QUERY.sql` sequentially — the script is organized into two parts:
   - **Data Cleaning** (top section)
   - **Business Analysis** (bottom section)
4. Review query outputs for insights into sales performance, revenue drivers, and promotional impact.

## 📌 Key Insights *(fill in after running the analysis)*

- Top-performing product categories by revenue: _TBD_
- Best-performing origin countries: _TBD_
- Effect of promotions on sales: _TBD_

## 👤 Author

**Ashish**
MBA, Department of Management Studies, IIT Roorkee

## 📄 License

This project is licensed under the [MIT License](LICENSE).

---

*This project demonstrates SQL data cleaning and exploratory/business analysis skills applied to a retail sales dataset.*
