SELECT COUNT(*) AS Total_Applications
FROM loan_raw;

SELECT COUNT(*) AS Approved_Loans
FROM loan_raw
WHERE Loan_Status='Y';

SELECT COUNT(*) AS Rejected_Loans
FROM loan_raw
WHERE Loan_Status='N';
SELECT ROUND(SUM(
CASE 
WHEN Loan_Status='Y' THEN 1
ELSE 0
END)*100/COUNT(*),2) AS Approval_Rate
FROM loan_raw;

SELECT ROUND(SUM(
CASE
WHEN Loan_Status='N' THEN 1
ELSE 0
END)*100/COUNT(*),2) AS Rejection_Rate
FROM loan_raw;

SELECT Gender,COUNT(*) AS Applications
FROM loan_raw
GROUP BY Gender;

SELECT Gender,ROUND(
SUM(CASE WHEN Loan_Status='Y' THEN 1 ELSE 0 END)*100/
COUNT(*),2) AS ApprovalRate
FROM loan_raw
GROUP BY Gender;

SELECT Married, COUNT(*) AS Applications
FROM loan_raw
GROUP BY Married;

SELECT Married,Loan_Status,COUNT(*) AS Total
FROM loan_raw
GROUP BY Married,Loan_Status;

SELECT Education,COUNT(*) AS Applications
FROM loan_raw
GROUP BY Education;

SELECT Education,Loan_Status,COUNT(*) AS Total
FROM loan_raw
GROUP BY Education,Loan_Status;

SELECT Education,ROUND(
SUM(CASE
WHEN Loan_Status='Y'
THEN 1
ELSE 0
END)*100/COUNT(*),2) AS ApprovalRate
FROM loan_raw
GROUP BY Education;

SELECT Self_Employed,COUNT(*) AS Customers
FROM loan_raw
GROUP BY Self_Employed;

SELECT Self_Employed,Loan_Status,COUNT(*) AS Total
FROM loan_raw
GROUP BY Self_Employed,Loan_Status;

SELECT Self_Employed,ROUND(
SUM(CASE
WHEN Loan_Status='Y'
THEN 1
ELSE 0
END)*100/COUNT(*),2) AS ApprovalRate
FROM loan_raw
GROUP BY Self_Employed;

SELECT Property_Area,COUNT(*) AS Applications
FROM loan_raw
GROUP BY Property_Area;

SELECT Property_Area, Loan_Status,COUNT(*) AS Total
FROM loan_raw
GROUP BY Property_Area,Loan_Status;

SELECT Property_Area,ROUND(AVG(LoanAmount),2) AS AvgLoan
FROM loan_raw
GROUP BY Property_Area;

SELECT ROUND(AVG(ApplicantIncome),2) AS Average_Applicant_Income
FROM loan_raw;

SELECT ROUND(AVG(TotalIncome),2) AS Average_Total_Income
FROM loan_raw;

SELECT Loan_ID,ApplicantIncome,CoapplicantIncome,TotalIncome
FROM loan_raw
ORDER BY TotalIncome DESC
LIMIT 10;

SELECT Loan_ID,TotalIncome
FROM loan_raw
ORDER BY TotalIncome ASC
LIMIT 10;

SELECT
Loan_ID,
TotalIncome
FROM loan_raw
ORDER BY TotalIncome ASC
LIMIT 10;

SELECT
IncomeCategory,
COUNT(*) AS Customers
FROM loan_raw
GROUP BY IncomeCategory;

SELECT IncomeCategory,Loan_Status,COUNT(*) AS Applications
FROM loan_raw
GROUP BY IncomeCategory, Loan_Status;

SELECT IncomeCategory,ROUND(SUM(
CASE 
WHEN Loan_Status='Y' THEN 1 ELSE 0 END)*100/COUNT(*),2) AS ApprovalRate
FROM loan_raw
GROUP BY IncomeCategory;

SELECT IncomeCategory,ROUND(SUM(
CASE 
WHEN Loan_Status='Y' THEN 1 ELSE 0 END)*100/COUNT(*),2) AS ApprovalRate
FROM loan_raw
GROUP BY IncomeCategory;

SELECT Loan_ID,TotalIncome,LoanAmount
FROM loan_raw
ORDER BY TotalIncome DESC;

SELECT Loan_ID,TotalIncome,LoanAmount
FROM loan_raw
ORDER BY TotalIncome DESC;

SELECT ROUND(AVG(LoanAmount),2) AS AverageLoanAmount
FROM loan_raw;

SELECT Loan_ID,LoanAmount
FROM loan_raw
ORDER BY LoanAmount DESC
LIMIT 10;

SELECT Loan_ID, LoanAmount
FROM loan_raw
ORDER BY LoanAmount ASC
LIMIT 10;

SELECT LoanAmountCategory,COUNT(*) AS Customers
FROM loan_raw
GROUP BY LoanAmountCategory;

SELECT LoanAmountCategory,Loan_Status,COUNT(*) AS Applications
FROM loan_raw
GROUP BY LoanAmountCategory, Loan_Status;

SELECT LoanAmountCategory,
ROUND(
SUM(CASE WHEN Loan_Status='Y' THEN 1 ELSE 0 END)
*100/COUNT(*),2) AS ApprovalRate
FROM loan_raw
GROUP BY LoanAmountCategory;

SELECT Education,ROUND(AVG(LoanAmount),2) AS AverageLoan
FROM loan_raw
GROUP BY Education;

SELECT Gender,ROUND(AVG(LoanAmount),2) AS AverageLoan
FROM loan_raw
GROUP BY Gender;

SELECT Property_Area,ROUND(AVG(LoanAmount),2) AS AverageLoan
FROM loan_raw
GROUP BY Property_Area;

SELECT Loan_ID,LoanAmount,IncomeCategory
FROM loan_raw
WHERE LoanAmountCategory='Large Loan'
ORDER BY LoanAmount DESC;

SELECT Credit_History,COUNT(*) AS Applications
FROM loan_raw
GROUP BY Credit_History;

SELECT Credit_History,Loan_Status,COUNT(*) AS Total
FROM loan_raw
GROUP BY Credit_History, Loan_Status;

SELECT Credit_History,
ROUND(
        SUM(CASE WHEN Loan_Status='Y' THEN 1 ELSE 0 END)*100.0/COUNT(*),2
) AS ApprovalRate
FROM loan_raw
GROUP BY Credit_History;

SELECT CreditRisk,COUNT(*) AS Customers
FROM loan_raw
GROUP BY CreditRisk;

SELECT Loan_ID,Gender,TotalIncome,LoanAmount,CreditRisk,Loan_Status
FROM loan_raw
WHERE CreditRisk='High Risk';

SELECT Loan_ID,TotalIncome,LoanAmount,ROUND(LoanToIncomeRatio,4) AS LoanToIncomeRatio
FROM loan_raw
ORDER BY LoanToIncomeRatio DESC
LIMIT 10;

SELECT ROUND(AVG(LoanToIncomeRatio),4) AS AvgLoanToIncomeRatio
FROM loan_raw;

SELECT Loan_ID, TotalIncome,LoanAmount,ROUND(LoanToIncomeRatio,4) AS LoanToIncomeRatio
FROM loan_raw
WHERE LoanToIncomeRatio > (
    SELECT AVG(LoanToIncomeRatio)
    FROM loan_raw
)
ORDER BY LoanToIncomeRatio DESC;

SELECT IncomeCategory,CreditRisk,COUNT(*) AS Customers
FROM loan_raw
GROUP BY IncomeCategory, CreditRisk
ORDER BY IncomeCategory;

SELECT IncomeCategory,ApprovalStatus,COUNT(*) AS Applications
FROM loan_raw
GROUP BY IncomeCategory, ApprovalStatus;
