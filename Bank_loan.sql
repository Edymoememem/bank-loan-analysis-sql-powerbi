select * 
from bank_loan_data;

SELECT COUNT(*) 
FROM bank_loan_data;

-- Total Loan Applications
SELECT COUNT(DISTINCT id) AS Total_Loan_Applications
FROM bank_loan_data;

-- MTD_TOTAL_LOAN_APPLICATIONS
SELECT COUNT(id) AS MTD_TOTAL_LOAN_APPLICATIONS
FROM bank_loan_data
WHERE MONTH(issue_date) =12 AND YEAR(issue_date) = 2021;

-- PMTD_TOTAL_LOAN_APPLICATIONS
SELECT COUNT(id) AS PMTD_TOTAL_LOAN_APPLICATIONS
FROM bank_loan_data
WHERE MONTH(issue_date) =11 AND YEAR(issue_date) = 2021;

-- TOTAL FUNDED AMOUNT
SELECT SUM(loan_amount) AS TOTAL_FUNDED_AMOUNT
FROM bank_loan_data;

-- MTD Total Funded Amount
SELECT SUM(loan_amount) AS MTD_TOTAL_FUNDED_AMOUNT
FROM bank_loan_data
WHERE MONTH(issue_date)= 12 AND YEAR(issue_date)= 2021;

-- PMTD Total Funded Amount
SELECT SUM(loan_amount) AS PMTD_TOTAL_FUNDED_AMOUNT
FROM bank_loan_data
WHERE MONTH(issue_date)= 11 AND YEAR(issue_date)= 2021;

-- TOTAL AMOUNT RECEIVED
SELECT SUM(total_payment) AS TOTAL_AMOUNT_RECEIVED
FROM bank_loan_data;

-- MTD Total AMOUNT RECEIVED
SELECT SUM(total_payment) AS MTD_TOTAL_AMOUNT_RECEIVED
FROM bank_loan_data
WHERE MONTH(issue_date)= 12 AND YEAR(issue_date)= 2021;

-- PMTD Total AMOUNT RECEIVED
SELECT SUM(total_payment) AS PMTD_TOTAL_AMOUNT_RECEIVED
FROM bank_loan_data
WHERE MONTH(issue_date)= 11 AND YEAR(issue_date)= 2021;

-- Average interest rate
SELECT Avg(int_rate)*100 AS Avg_Interest_Rate
FROM bank_loan_data;

-- MTD Average interest rate
SELECT Avg(int_rate)*100 AS MTD_Avg_Interest_Rate
FROM bank_loan_data
WHERE MONTH(issue_date)=12 AND YEAR(issue_date)= 2021;

-- PMTD Average interest rate
SELECT Avg(int_rate)*100 AS PMTD_Avg_Interest_Rate
FROM bank_loan_data
WHERE MONTH(issue_date)=11 AND YEAR(issue_date)= 2021;

-- AVG_DTI
SELECT ROUND(Avg(dti), 4)*100 AS Avg_DTI
FROM bank_loan_data;

-- MTD_AVG_DTI
SELECT ROUND(Avg(dti), 4)*100 AS MTD_Avg_DTI
FROM bank_loan_data
WHERE MONTH(issue_date)=12 AND YEAR(issue_date)= 2021;

-- PMTD_AVG_DTI
SELECT ROUND(Avg(dti), 4)*100 AS PMTD_Avg_DTI
FROM bank_loan_data
WHERE MONTH(issue_date)=11 AND YEAR(issue_date)= 2021;

-- Good Loan Percentage
SELECT
    (COUNT(
    CASE WHEN loan_status = 'Fully Paid' OR loan_status = 'Current' 
    THEN id END) * 100.0) / 
	COUNT(id) AS Good_Loan_Percentage
FROM bank_loan_data;

-- Good Loan Applications
SELECT COUNT(id) AS Good_Loan_Applications
FROM bank_loan_data
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current';

-- Good Loan Funded Amount
SELECT SUM(loan_amount) AS Good_Loan_Funded_Amount
FROM bank_loan_data
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current';

-- Good Loan Amount Received
SELECT SUM(total_payment) AS Good_Loan_Amount_Received
FROM bank_loan_data
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current';

-- Bad Loan Percentage
SELECT
    (COUNT(CASE WHEN loan_status = 'Charged Off' THEN id END) * 100.0) / 
	COUNT(id) AS Bad_Loan_Percentage
FROM bank_loan_data;

-- Bad Loan APplications
SELECT COUNT(id) 
FROM bank_loan_data
WHERE loan_status ='charged off';

-- Bad Loan Funded Amount
SELECT SUM(loan_amount) AS Bad_Loan_Funded_Amount
FROM bank_loan_data
WHERE loan_status ='charged off';

-- Bad Loan Amount Received
SELECT SUM(total_payment) AS Bad_Loan_Amount_Received
FROM bank_loan_data
WHERE loan_status = 'charged off';

-- Loan Status
SELECT
        loan_status,
        COUNT(id) AS Total_Loan_Application,
        SUM(total_payment) AS Total_Amount_Received,
        SUM(loan_amount) AS Total_Funded_Amount,
        AVG(int_rate * 100) AS Interest_Rate,
        AVG(dti * 100) AS DTI
    FROM bank_loan_data
    GROUP BY loan_status;
    
  -- LOAN STATUS MTD  
SELECT 
	loan_status, 
	SUM(total_payment) AS MTD_Total_Amount_Received, 
	SUM(loan_amount) AS MTD_Total_Funded_Amount 
FROM bank_loan_data
WHERE MONTH(issue_date) = 12 
GROUP BY loan_status;

-- MONTHLY TRENDS
SELECT
MONTH(issue_date) AS Month_number,
MONTHNAME(issue_date) AS Month_name, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM bank_loan_data
GROUP BY MONTH(issue_date), MONTHNAME(issue_date)
ORDER BY MONTH(issue_date);

-- State 
SELECT
address_state as State, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM bank_loan_data
GROUP BY address_state
ORDER BY address_state;

-- PURPOSE
SELECT
purpose AS Purpose, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM bank_loan_data
GROUP BY purpose
ORDER BY purpose;

-- Employee_Length
SELECT
emp_length AS Employee_Length, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM bank_loan_data
GROUP BY emp_length
ORDER BY emp_length;

-- Home_Ownership
SELECT
home_ownership AS Home_Ownership, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM bank_loan_data
GROUP BY home_ownership
ORDER BY home_ownership;

SELECT
home_ownership, COUNT(Id)
FROM bank_loan_data
WHERE home_ownership = 'RENT'
GROUP BY home_ownership;



