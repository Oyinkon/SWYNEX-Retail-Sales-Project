# SWYNEX-Retail-Sales-Project

## Project Overview
This project focuses on cleaning and preparing retail sales transaction data using MySQL. The goal was to improve data quality by identifying duplicate records, checking invalid dates, handling missing values, and preparing a clean dataset for analysis.

## Tools Used
- MySQL
- MySQL Workbench
  
## Data Cleaning Process
1. Imported the raw retail sales dataset into MySQL.
2. Inspected the dataset to understand its structure and identify data quality issues.
3. Identified 23 exact duplicate rows by comparing transaction fields.
4. Removed the duplicate rows.
5. Identified and separated 9 records containing invalid dates.
6. Checked for missing unit prices. No missing prices were found.
7. Prepared the accepted records for analysis.
8. Converted valid dates into SQL date format.
9. Calculated sales amounts for transactions that were not returned.

## Data Quality Summary

| Description | Records |
|---|---:|
| Records before cleaning | 515 |
| Duplicate rows identified | 23 |
| Invalid-date records quarantined | 9 |
| Accepted records | 483 |
| Missing unit prices | 0 |

## Key Result
The accepted dataset contains 483 records ready for further analysis.

Total sales revenue from non-returned transactions was 699,180.

## Validation
Three validation scenarios were tested:
- Sales amount calculation.
- Missing unit price handling.
- Invalid date conversion.

Screenshots of the checks and results are available in the `screenshots` folder.

## Project Files
- `retail_sales_clean.csv` – cleaned dataset.
- `retail_sales_cleaning.sql` – SQL cleaning script.
- `quality_log.md` – detailed data quality checks and validation results.
- `screenshots/` – evidence of the cleaning and validation process.

## Conclusion
This project demonstrates the use of SQL to identify and address data quality issues, validate transaction records, and prepare a reliable dataset for analysis.
