# Loan Default Risk Analysis

An end-to-end data analytics project focused on identifying high-risk customer segments, analyzing loan default patterns, and identifying applications that require manual review.

## Project Overview

This project analyzes customer financial information, loan characteristics, credit history, and repayment-related factors to understand loan default patterns.

The analysis identifies customer segments with higher historical default rates and highlights applications that may require additional review before loan approval.

## Business Problem

**Which customer segments have the highest loan default probability, and which applications should the credit team manually review?**

The objective is to analyze loan application data, identify important risk factors, understand customer default patterns, and provide practical recommendations to support better credit risk assessment.

## Tools & Technologies

* **Excel** – Data review, validation, and initial data inspection
* **Python** – Data cleaning and analysis using Pandas and NumPy, with Matplotlib visualizations
* **MySQL** – Data querying and answering business questions
* **Power BI** – Interactive dashboards and business insights

## Data Source

The project uses the Credit Risk Dataset from Kaggle.

* **Dataset:** Credit Risk Dataset
* **Source:** Kaggle – Laotse

[View Dataset on Kaggle](https://www.kaggle.com/datasets/laotse/credit-risk-dataset)

The original dataset contains 32,581 records and 12 columns. After data cleaning and validation, the final dataset contains 28,488 records.

## Analysis Highlights

* Analyzed total loan applications, defaulted loans, and overall default rate.
* Evaluated default rates across different loan grades.
* Compared default patterns by home ownership and income groups.
* Examined the relationship between loan-to-income ratio and loan defaults.
* Analyzed previous credit default history.
* Compared average income and loan amounts between defaulted and non-defaulted customers.
* Identified applications with multiple sample risk conditions for manual review.

## Key Business Findings

| Metric / Finding                           |             Result |
| ------------------------------------------ | -----------------: |
| Total Loan Applications                    |             28,488 |
| Defaulted Loans                            |              6,187 |
| Non-Defaulted Loans                        |             22,301 |
| Overall Default Rate                       |             21.72% |
| Total Loan Amount                          |        275,157,900 |
| Average Loan Amount                        |           9,658.73 |
| Highest Default Rate by Loan Grade         |   Grade G – 98.31% |
| Highest Default Rate by Home Ownership     |      RENT – 31.27% |
| Highest Default Rate by LTI Group          | Above 40% – 75.50% |
| Default Rate with Previous Default History |             37.83% |
| Applications Flagged for Manual Review     |              3,075 |

## Recommendations

* Carefully review applications belonging to high-risk loan grades, especially Grade G.
* Assess the repayment capacity of RENT customers before loan approval.
* Prioritize applications with a high loan-to-income ratio.
* Consider previous credit default history during credit risk assessment.
* Review applications that meet multiple sample risk conditions before approval.

## Manual Review Criteria

Applications were flagged for manual review when they met at least two of the following sample risk conditions:

1. Loan-to-income ratio greater than 40%.
2. Loan interest rate greater than or equal to 15%.
3. Loan grade belonging to D, E, F, or G.

**Total applications flagged: 3,075**

*These are analytical criteria defined for this project and do not represent an actual bank's credit approval policy.*

## Power BI Dashboard

The Power BI report contains two pages:

1. **Loan Default Overview** – Overall loan applications, default performance, loan grade distribution, home ownership patterns, and income-group default rates.
2. **Loan Risk & Manual Review** – Risk factors, loan grade and LTI analysis, customer income versus loan amount, employment length, and manual review applications.

### Page 1 – Loan Default Overview

[Add Page 1 Dashboard Screenshot Here]

### Page 2 – Loan Risk & Manual Review

[Add Page 2 Dashboard Screenshot Here]

## Conclusion

This project demonstrates an end-to-end data analytics workflow, from raw data inspection and cleaning to SQL-based analysis and interactive Power BI dashboards.

The findings highlight how loan grade, home ownership, loan-to-income ratio, and previous credit default history relate to historical loan default rates.

The analysis helps identify higher-risk customer segments and applications that may benefit from additional manual review.

*Note: Default rates in this project represent historical patterns in the dataset. They are not predictions of an individual customer's future default probability.*
