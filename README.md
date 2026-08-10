# Bank Loan Approval Analysis

## Project Overview

This project presents an end-to-end **Bank Loan Approval Analysis** using SQL, Excel, and Power BI.

The objective is to analyze loan applications and identify patterns in loan approval performance, applicant characteristics, income, credit risk, education, gender, marital status, employment status, and property area.

The project follows a complete data analytics workflow:

**Raw Dataset → SQL Cleaning & Analysis → Excel Analysis → Power BI Dashboard → Business Insights**

---

## Business Objective

The main objectives of this project are to:

- Analyze overall loan approval performance
- Identify approval and rejection patterns
- Understand applicant characteristics
- Analyze income and loan amount patterns
- Examine credit-risk indicators
- Compare approval trends across customer segments
- Build an interactive dashboard for business decision-making
- Generate actionable business insights

---

## Dataset

The dataset contains **614 loan applications** and **13 columns**.

### Key Columns

- Loan_ID
- Gender
- Married
- Dependents
- Education
- Self_Employed
- ApplicantIncome
- CoapplicantIncome
- LoanAmount
- Loan_Amount_Term
- Credit_History
- Property_Area
- Loan_Status

### Dataset Source

The dataset was obtained from **Kaggle** and is used for educational and portfolio analysis purposes.

The raw dataset is available in:

`Dataset/Bank_Loan_Raw.csv`

---

## Key KPIs

| KPI | Value |
|---|---:|
| Total Applications | 614 |
| Approved Loans | 422 |
| Rejected Loans | 192 |
| Approval Rate | 68.73% |
| Average Loan Amount | 145.75 |
| Average Applicant Income | 5.40K |
| Average Total Income | 7.02K |

---

## Project Workflow

### 1. Data Collection

A publicly available bank loan dataset was obtained from Kaggle.

The raw dataset is stored in:

`Dataset/Bank_Loan_Raw.csv`

---

### 2. SQL Data Cleaning

SQL was used to prepare and analyze the loan application data.

The SQL workflow included:

- Database/table creation
- Data inspection
- Data cleaning
- Handling missing values
- Data type checks
- Filtering and aggregation
- Loan approval analysis
- Income analysis
- Credit history analysis
- Customer segmentation

SQL scripts are available in:

`SQL/`

---

### 3. Excel Analysis

Excel was used for exploratory analysis and dashboard preparation.

Activities included:

- Data validation
- Data cleaning
- Pivot tables
- KPI calculations
- Loan approval analysis
- Gender analysis
- Education analysis
- Property-area analysis
- Income analysis
- Dashboard creation

Excel files are available in:

`Excel/`

---

### 4. Power BI Dashboard

Power BI was used to create an interactive loan approval dashboard.

The dashboard contains KPI cards and visualizations for:

- Total Applications
- Approved Loans
- Rejected Loans
- Approval Rate
- Average Loan Amount
- Average Applicant Income
- Average Total Income
- Loan Approval Status
- Applications by Gender
- Applications by Education
- Applications by Property Area
- Approved Loans by Gender
- Average Loan Amount by Property Area
- Average Total Income by Loan Status
- Approval Rate by Education

### Interactive Filters

The dashboard includes slicers for:

- Gender
- Education
- Property Area
- Married
- Self Employed
- Credit Risk

These filters allow users to interactively explore different applicant segments.

The Power BI file is available in:

`Power BI/`

---

## Dashboard Preview

### Power BI Dashboard

![Power BI Dashboard](Images/powerbi_dashboard.png)

### Excel Dashboard

![Excel Dashboard](Images/excel_dashboard.png)

---

## Key Business Insights

### 1. Overall Loan Performance

The dataset contains 614 loan applications.

- Approved Loans: 422
- Rejected Loans: 192
- Approval Rate: 68.73%

Approximately two-thirds of the applications were approved.

---

### 2. Education Analysis

Graduate applicants recorded a higher approval rate than non-graduate applicants.

- Graduate Approval Rate: 70.83%
- Non-Graduate Approval Rate: 61.19%

Education appears to have some relationship with approval outcomes, although it should not be considered independently when evaluating loan applications.

---

### 3. Property Area Analysis

Applications were distributed across three property areas:

- Semiurban: 233 applications
- Urban: 202 applications
- Rural: 179 applications

Semiurban areas recorded the highest number of applications.

This may indicate strong demand for lending products in semiurban markets.

---

### 4. Gender Analysis

The dataset contains more applications from male applicants than female applicants.

However, application volume should not be confused with approval probability. Approval rates should be evaluated separately for each gender.

---

### 5. Income Analysis

Income alone does not determine loan approval.

Loan approval can depend on several factors, including:

- Applicant income
- Co-applicant income
- Credit history
- Loan amount
- Loan-to-income relationship
- Property area
- Applicant characteristics

A multi-factor approach is therefore more appropriate for loan risk assessment.

---

### 6. Credit Risk Analysis

Credit history is an important indicator when evaluating loan applications.

Applicants with stronger credit histories generally represent lower lending risk, while weaker credit histories may require additional assessment.

Credit history should therefore be analyzed together with income, loan requirements, and other applicant characteristics.

---

## Business Recommendations

### Recommendation 1 — Strengthen Credit Risk Assessment

Credit history should be included as an important component of the loan evaluation process.

### Recommendation 2 — Use Multiple Risk Factors

Loan approval decisions should not rely on a single variable.

Income, credit history, loan amount, property area, and applicant characteristics should be evaluated together.

### Recommendation 3 — Focus on High-Demand Segments

Semiurban areas recorded the highest number of applications.

Banks could investigate this segment further and develop targeted lending products.

### Recommendation 4 — Analyze Rejected Applications

The 192 rejected applications should be investigated to identify the most common rejection patterns and potential opportunities to improve application quality.

---

## Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL | Data cleaning and SQL analysis |
| Microsoft Excel | Data analysis, Pivot Tables and dashboard |
| Power BI | Interactive dashboard and visualization |
| SQL | Data transformation and business analysis |
| GitHub | Project documentation and version control |

---

## Project Structure

```text
Bank-loan-approval-analysis/
│
├── Dataset/
│   └── Bank_Loan_Raw.csv
│
├── Excel/
│   ├── Bank_Loan_dashboard.xlsx
│   ├── Bank_Loan_Cleaned.csv
│   └── Bank_Loan_Cleaned.xlsx
│
├── Images/
│   ├── excel_dashboard.png
│   └── powerbi_dashboard.png
│
├── Power BI/
│   └── Bank_loan_approval_dashboard.pbix
│
├── SQL/
│   ├── advanced_sql.sql
│   ├── Business_analysis.sql
│   └── database_setup_and_cleaning.sql
│
├── docs/
│   └── business_insights.md
│
└── README.md