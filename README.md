# Finance Transaction Analytics (SQL Server + Power BI)

An end-to-end analytics project: cleaning raw transaction and customer data in SQL Server, then reporting on it in an interactive Power BI dashboard.

## Business requirements
- Total Amount (with year-on-year comparison)
- Total Transactions and yearly volume changes
- Average Transaction Value
- Total Fees and Total Tax

## Data
| Table | Raw rows | Columns |
|---|---|---|
| Finance | 50,069 | 15 |
| Customers | 5,000 | 11 |

## Data cleaning (SQL)
- Removed 69 duplicate transaction IDs using a CTE with `ROW_NUMBER()`, leaving 50,000 transactions
- Trimmed extra spaces in text columns and standardised currency codes to upper case
- Corrected the misspelled channel value `M@bile App` to `Mobile App`
- Flagged negative amounts for review and excluded them from a separate clean amount column

## Data model and Calendar table
The Calendar table is related to the transaction table (one-to-many) on the transaction date. A standard DAX definition:

```DAX
Calendar =
ADDCOLUMNS (
    CALENDAR (
        MIN ( Finance_clean[transaction_date] ),
        MAX ( Finance_clean[transaction_date] )
    ),
    "Year", YEAR ( [Date] ),
    "Month Number", MONTH ( [Date] ),
    "Month", FORMAT ( [Date], "MMM" ),
    "Day Name", FORMAT ( [Date], "dddd" )
)
```

`Month` is sorted by `Month Number` so months appear in calendar order.

## Dashboard
- KPI cards: Total Amount, Total Transactions, Average Transaction Value, Total Fees, Total Tax
- Monthly trend and year-wise comparison of amount
- Amount by merchant category and top 10 customers
- Transactions by type and gender, and a transaction status view
- Map by state and city
- Slicers for year and day

## Tools
SQL Server, Power BI, DAX, Excel

## Files
- `SQLQuery2.sql`, `SQLQuery3.sql`: checks and cleaning scripts
- `FINANCE_TRANSACTION_ANALYTICS.pbix`: dashboard
- `Power BI_BR.docx`: requirements

## Dashboard preview
Add a screenshot here: `![Dashboard](dashboard.png)`
