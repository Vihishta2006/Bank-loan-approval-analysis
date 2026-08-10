SELECT Loan_ID,TotalIncome,
RANK() OVER(ORDER BY TotalIncome DESC) AS IncomeRank
FROM loan_raw;

SELECT Loan_ID,LoanAmount,
DENSE_RANK() OVER(ORDER BY LoanAmount DESC) AS LoanRank
FROM loan_raw;

SELECT *
FROM (
    SELECT Loan_ID,TotalIncome,
DENSE_RANK() OVER(ORDER BY TotalIncome DESC) AS IncomeRank
FROM loan_raw
) AS RankedCustomers
WHERE IncomeRank <= 5;

WITH IncomeSummary AS
(
SELECT Property_Area,AVG(TotalIncome) AS AvgIncome
FROM loan_raw
GROUP BY Property_Area
)
SELECT * FROM IncomeSummary;

WITH AvgIncome AS
(
SELECT AVG(TotalIncome) AS AvgIncome
FROM loan_raw
)
SELECT Loan_ID,TotalIncome
FROM loan_raw, AvgIncome
WHERE TotalIncome > AvgIncome.AvgIncome;

SELECT COUNT(*) AS TotalApplications
FROM loan_raw;

SELECT COUNT(*) AS ApprovedLoans
FROM loan_raw
WHERE Loan_Status='Y';

SELECT COUNT(*) AS RejectedLoans
FROM loan_raw
WHERE Loan_Status='N';

SELECT ROUND(AVG(LoanAmount),2) AS AvgLoanAmount
FROM loan_raw;


SELECT ROUND(AVG(TotalIncome),2) AS AvgTotalIncome
FROM loan_raw;