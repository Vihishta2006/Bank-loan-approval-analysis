CREATE DATABASE Bank_Loan_Analysis;
USE Bank_Loan_Analysis;
CREATE TABLE loan_raw
(
Loan_ID VARCHAR(20),
Gender VARCHAR(20),
Married VARCHAR(10),
Dependents VARCHAR(10),
Education VARCHAR(30),
Self_Employed VARCHAR(10),
ApplicantIncome INT,
CoapplicantIncome INT,
LoanAmount INT,
Loan_Amount_Term INT,
Credit_History INT,
Property_Area VARCHAR(30),
Loan_Status VARCHAR(10)
);

SHOW TABLES;
SELECT * FROM loan_raw
LIMIT 10;

SELECT COUNT(*) FROM loan_raw;
SHOW WARNINGS;
DESCRIBE loan_raw;
SELECT COUNT(*) AS TotalRows,
COUNT(Loan_ID) AS LoanID_Count
FROM loan_raw;

SELECT MIN(Loan_ID), MAX(Loan_ID)
FROM loan_raw;

SELECT * FROM loan_raw
ORDER BY Loan_ID DESC
LIMIT 10;

DROP TABLE loan_raw;

CREATE TABLE loan_raw (
    Loan_ID VARCHAR(20),
    Gender VARCHAR(10),
    Married VARCHAR(10),
    Dependents VARCHAR(10),
    Education VARCHAR(30),
    Self_Employed VARCHAR(10),
    ApplicantIncome INT,
    CoapplicantIncome INT,
    LoanAmount INT,
    Loan_Amount_Term INT,
    Credit_History INT,
    Property_Area VARCHAR(30),
    Loan_Status VARCHAR(10)
);

SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;
SHOW VARIABLES LIKE 'local_infile';

LOAD DATA LOCAL INFILE
'D:/Downloads/Data Analyst Projects/Bank loan Anlaysis/Dataset/Bank_Loan_Raw.csv'
INTO TABLE loan_raw
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
Loan_ID,
Gender,
Married,
Dependents,
Education,
Self_Employed,
ApplicantIncome,
CoapplicantIncome,
LoanAmount,
Loan_Amount_Term,
Credit_History,
Property_Area,
Loan_Status
);

DROP TABLE IF EXISTS loan_raw;
CREATE TABLE loan_raw (
    Loan_ID VARCHAR(20),
    Gender VARCHAR(10),
    Married VARCHAR(10),
    Dependents VARCHAR(10),
    Education VARCHAR(30),
    Self_Employed VARCHAR(10),
    ApplicantIncome INT,
    CoapplicantIncome INT,
    LoanAmount INT,
    Loan_Amount_Term INT,
    Credit_History INT,
    Property_Area VARCHAR(30),
    Loan_Status VARCHAR(10)
);
SELECT COUNT(*) FROM loan_raw;
SELECT COUNT(DISTINCT Loan_ID) AS Unique_Loans
FROM loan_raw;

SELECT COUNT(*) AS Total_Rows
FROM loan_raw;

SELECT COUNT(*) FROM loan_raw
WHERE Loan_ID IS NULL OR Loan_ID = '';
DROP TABLE loan_raw;
CREATE TABLE loan_raw (
    Loan_ID VARCHAR(20),
    Gender VARCHAR(20),
    Married VARCHAR(20),
    Dependents VARCHAR(20),
    Education VARCHAR(30),
    Self_Employed VARCHAR(20),
    ApplicantIncome VARCHAR(20),
    CoapplicantIncome VARCHAR(20),
    LoanAmount VARCHAR(20),
    Loan_Amount_Term VARCHAR(20),
    Credit_History VARCHAR(20),
    Property_Area VARCHAR(30),
    Loan_Status VARCHAR(20)
);
SELECT COUNT(*) AS TotalRows 
FROM loan_raw;
SELECT * FROM loan_raw
LIMIT 10;
DESCRIBE loan_raw;

SELECT
SUM(CASE WHEN Loan_ID='' THEN 1 ELSE 0 END) AS Loan_ID_Blank,

SUM(CASE WHEN Gender='' THEN 1 ELSE 0 END) AS Gender_Blank,

SUM(CASE WHEN Married='' THEN 1 ELSE 0 END) AS Married_Blank,

SUM(CASE WHEN Dependents='' THEN 1 ELSE 0 END) AS Dependents_Blank,

SUM(CASE WHEN Education='' THEN 1 ELSE 0 END) AS Education_Blank,

SUM(CASE WHEN Self_Employed='' THEN 1 ELSE 0 END) AS Self_Employed_Blank,

SUM(CASE WHEN ApplicantIncome='' THEN 1 ELSE 0 END) AS ApplicantIncome_Blank,

SUM(CASE WHEN CoapplicantIncome='' THEN 1 ELSE 0 END) AS CoapplicantIncome_Blank,

SUM(CASE WHEN LoanAmount='' THEN 1 ELSE 0 END) AS LoanAmount_Blank,

SUM(CASE WHEN Loan_Amount_Term='' THEN 1 ELSE 0 END) AS LoanTerm_Blank,

SUM(CASE WHEN Credit_History='' THEN 1 ELSE 0 END) AS CreditHistory_Blank,

SUM(CASE WHEN Property_Area='' THEN 1 ELSE 0 END) AS PropertyArea_Blank,

SUM(CASE WHEN Loan_Status='' THEN 1 ELSE 0 END) AS LoanStatus_Blank
FROM loan_raw;

SELECT Loan_ID, COUNT(*) AS Duplicate_Count
FROM loan_raw
GROUP BY Loan_ID
HAVING COUNT(*) > 1;

SELECT DISTINCT Gender
FROM loan_raw;

SELECT DISTINCT Married
FROM loan_raw;

SELECT DISTINCT Dependents
FROM loan_raw;

SELECT DISTINCT Education
FROM loan_raw;

SELECT DISTINCT Self_Employed
FROM loan_raw;

SELECT DISTINCT Property_Area
FROM loan_raw;

SELECT DISTINCT Loan_Status
FROM loan_raw;

UPDATE loan_raw
SET
Gender = NULLIF(Gender,''),

Married = NULLIF(Married,''),

Dependents = NULLIF(Dependents,''),

Self_Employed = NULLIF(Self_Employed,''),

LoanAmount = NULLIF(LoanAmount,''),

Loan_Amount_Term = NULLIF(Loan_Amount_Term,''),

Credit_History = NULLIF(Credit_History,'');

SET SQL_SAFE_UPDATES = 0;
SET SQL_SAFE_UPDATES = 1;

SELECT
    SUM(Gender IS NULL) AS Gender_NULL,
    SUM(Married IS NULL) AS Married_NULL,
    SUM(Dependents IS NULL) AS Dependents_NULL,
    SUM(Education IS NULL) AS Education_NULL,
    SUM(Self_Employed IS NULL) AS SelfEmp_NULL,
    SUM(ApplicantIncome IS NULL) AS ApplicantIncome_NULL,
    SUM(CoapplicantIncome IS NULL) AS CoapplicantIncome_NULL,
    SUM(LoanAmount IS NULL) AS LoanAmount_NULL,
    SUM(Loan_Amount_Term IS NULL) AS LoanTerm_NULL,
    SUM(Credit_History IS NULL) AS CreditHistory_NULL,
    SUM(Property_Area IS NULL) AS PropertyArea_NULL,
    SUM(Loan_Status IS NULL) AS LoanStatus_NULL
FROM loan_raw;

SELECT Gender, COUNT(*) AS CountGender
FROM loan_raw
WHERE Gender IS NOT NULL
GROUP BY Gender
ORDER BY CountGender DESC;

UPDATE loan_raw
SET Gender = 'Male'
WHERE Gender IS NULL;

SELECT COUNT(*) AS Remaining_NULLs
FROM loan_raw
WHERE Gender IS NULL;

SELECT Married, COUNT(*) AS CountMarried
FROM loan_raw
WHERE Married IS NOT NULL
GROUP BY Married
ORDER BY CountMarried DESC;

UPDATE loan_raw
SET Married = 'Yes'
WHERE Married IS NULL;

SELECT COUNT(*)
FROM loan_raw
WHERE Married IS NULL;

SELECT Dependents, COUNT(*) AS CountDependents
FROM loan_raw
WHERE Dependents IS NOT NULL
GROUP BY Dependents
ORDER BY CountDependents DESC;

UPDATE loan_raw
SET Dependents = '0'
WHERE Dependents IS NULL;

SELECT COUNT(*)
FROM loan_raw
WHERE Dependents IS NULL;

SELECT Self_Employed, COUNT(*) AS CountSelfEmp
FROM loan_raw
WHERE Self_Employed IS NOT NULL
GROUP BY Self_Employed
ORDER BY CountSelfEmp DESC;

UPDATE loan_raw
SET Self_Employed = 'No'
WHERE Self_Employed IS NULL;

SELECT COUNT(*)
FROM loan_raw
WHERE Self_Employed IS NULL;

WITH OrderedLoan AS (
    SELECT
        LoanAmount,
        ROW_NUMBER() OVER (ORDER BY LoanAmount) AS RowNum,
        COUNT(*) OVER () AS TotalRows
    FROM loan_raw
    WHERE LoanAmount IS NOT NULL
)

SELECT AVG(LoanAmount) AS MedianLoanAmount
FROM OrderedLoan
WHERE RowNum IN (
    FLOOR((TotalRows + 1)/2),
    FLOOR((TotalRows + 2)/2)
);

UPDATE loan_raw
SET LoanAmount = 128
WHERE LoanAmount IS NULL;

SELECT COUNT(*)
FROM loan_raw
WHERE LoanAmount IS NULL;

SELECT
    Loan_Amount_Term,
    COUNT(*) AS CountTerm
FROM loan_raw
WHERE Loan_Amount_Term IS NOT NULL
GROUP BY Loan_Amount_Term
ORDER BY CountTerm DESC;

UPDATE loan_raw
SET Loan_Amount_Term = 360
WHERE Loan_Amount_Term IS NULL;

SELECT COUNT(*)
FROM loan_raw
WHERE Loan_Amount_Term IS NULL;

SELECT Credit_History, COUNT(*) AS CountHistory
FROM loan_raw
WHERE Credit_History IS NOT NULL
GROUP BY Credit_History
ORDER BY CountHistory DESC;

UPDATE loan_raw
SET Credit_History = 1
WHERE Credit_History IS NULL;

SELECT COUNT(*)
FROM loan_raw
WHERE Credit_History IS NULL;

SELECT
    SUM(Gender IS NULL) AS Gender_NULL,
    SUM(Married IS NULL) AS Married_NULL,
    SUM(Dependents IS NULL) AS Dependents_NULL,
    SUM(Education IS NULL) AS Education_NULL,
    SUM(Self_Employed IS NULL) AS SelfEmp_NULL,
    SUM(ApplicantIncome IS NULL) AS ApplicantIncome_NULL,
    SUM(CoapplicantIncome IS NULL) AS CoapplicantIncome_NULL,
    SUM(LoanAmount IS NULL) AS LoanAmount_NULL,
    SUM(Loan_Amount_Term IS NULL) AS LoanTerm_NULL,
    SUM(Credit_History IS NULL) AS CreditHistory_NULL,
    SUM(Property_Area IS NULL) AS PropertyArea_NULL,
    SUM(Loan_Status IS NULL) AS LoanStatus_NULL
FROM loan_raw;

ALTER TABLE loan_raw
ADD COLUMN TotalIncome INT;

UPDATE loan_raw
SET TotalIncome = ApplicantIncome + CoapplicantIncome;

SELECT Loan_ID, ApplicantIncome,CoapplicantIncome,TotalIncome
FROM loan_raw
LIMIT 10;

ALTER TABLE loan_raw
ADD COLUMN IncomeCategory VARCHAR(20);

UPDATE loan_raw
SET IncomeCategory =
CASE
    WHEN TotalIncome < 4000 THEN 'Low Income'
    WHEN TotalIncome BETWEEN 4000 AND 8000 THEN 'Medium Income'
    ELSE 'High Income'
END;

SELECT IncomeCategory,COUNT(*) AS Customers
FROM loan_raw
GROUP BY IncomeCategory;

ALTER TABLE loan_raw
ADD COLUMN LoanAmountCategory VARCHAR(20);

UPDATE loan_raw
SET LoanAmountCategory =
CASE
    WHEN LoanAmount < 100 THEN 'Small Loan'
    WHEN LoanAmount BETWEEN 100 AND 200 THEN 'Medium Loan'
    ELSE 'Large Loan'
END;

SELECT LoanAmountCategory,COUNT(*) AS Loans
FROM loan_raw
GROUP BY LoanAmountCategory;

ALTER TABLE loan_raw
ADD COLUMN LoanToIncomeRatio DECIMAL(10,4);

UPDATE loan_raw
SET LoanToIncomeRatio = LoanAmount / TotalIncome;

SELECT Loan_ID,TotalIncome,LoanAmount,LoanToIncomeRatio
FROM loan_raw
LIMIT 10;

ALTER TABLE loan_raw
ADD COLUMN CreditRisk VARCHAR(20);


UPDATE loan_raw
SET CreditRisk =
CASE
    WHEN Credit_History = 1 THEN 'Low Risk'
    ELSE 'High Risk'
END;

SELECT CreditRisk,COUNT(*) AS Customers
FROM loan_raw
GROUP BY CreditRisk;

ALTER TABLE loan_raw
ADD COLUMN ApprovalStatus VARCHAR(20);

UPDATE loan_raw
SET ApprovalStatus =
CASE
    WHEN Loan_Status = 'Y' THEN 'Approved'
    ELSE 'Rejected'
END;

SELECT ApprovalStatus,COUNT(*) AS Applications
FROM loan_raw
GROUP BY ApprovalStatus;