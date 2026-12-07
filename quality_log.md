# Retail Sales Data Cleaning – Quality Log

## 1. Project Information

- **Project:** Retail Sales Data Cleaning
- **Task:** Task 01 – Clean Transaction Records
- **Tool:** MySQL Workbench
- **Output file:** retail_sales_clean.csv

## 2. Data Quality Summary

| Data quality check | Records | Action taken |
|---|---:|---|
| Original records imported | 515 | Preserved in raw table |
| Exact duplicate records | 23 | Identified and removed |
| Records after duplicate removal | 492 | Retained |
| Invalid dates | 9 | Moved to quarantine |
| Missing unit prices | 0 | No records affected |
| Accepted records | 483 | Exported to clean CSV |

## 3. Cleaning Actions

1. Created a working copy of the original dataset.
2. Used SQL `ROW_NUMBER()` to identify exact duplicate transactions.
3. Retained the first copy and excluded subsequent exact copies.
4. Used `TRIM()` to remove unnecessary spaces from category values.
5. Identified records containing invalid dates.
6. Moved invalid-date records into a quarantine table.
7. Checked for missing unit prices.
8. Converted valid dates using `STR_TO_DATE()`.
9. Calculated sales amounts using quantity multiplied by unit price for non-returned transactions.

## 4. Validation and Testing Log

| Test | Expected result | Observed result | Status |
|---|---|---|---|
| Normal calculation | Quantity × unit price | 8 × 450 = 3,600 | Passed |
| Missing unit price | Missing price rejected | REJECTED - Missing unit price | Passed |
| Invalid date | Invalid date returns NULL | Empty/NULL conversion result | Passed |

## 5. Revenue Summary

Total sales revenue from non-returned transactions:

**699,180**

## 6. Reconciliation

515 = 23 + 9 + 483

All 515 imported records were accounted for as duplicates, quarantined records, or accepted records.

## 7. Assumptions and Limitations

- Exact duplicates were identified by comparing transaction fields, not order ID alone.
- Repeated order IDs were not automatically treated as duplicate transactions.
- Records with invalid dates were quarantined rather than deleted.
- No missing unit prices were found in the imported dataset.
- The analysis was based on 515 imported records. The assignment brief's stated dataset count of 525 should be reconciled with the supplied CSV before final submission.

## 8. Output

- `retail_sales_clean.csv` – cleaned and accepted transaction records.
- `quality_log.md` – record of data quality checks, cleaning actions, and test results.
