#KPI

#1) Number Of Applications
#a
SELECT count(ID) AS Total_Loan_Application
FROM financial_loan;

#b
select count(id) as MTD_Loan_Application
from financial_loan
WHERE MONTH(issue_date) = MONTH(CURDATE());

#c
SELECT COUNT(id) AS PMTD_Loan_Application
FROM financial_loan
WHERE issue_date BETWEEN DATE_FORMAT(DATE_SUB((SELECT MAX(issue_date) FROM financial_loan), INTERVAL 1 MONTH), '%Y-%m-01')
AND LAST_DAY(DATE_SUB((SELECT MAX(issue_date) FROM financial_loan), INTERVAL 1 MONTH));
  
#2) Funded Amount
#a
select sum(loan_amount) as Total_Funded_Amount
from financial_loan;

#b
select sum(loan_amount) as MTD_Total_Funded_Amount
from financial_loan
WHERE MONTH(issue_date) = MONTH(CURDATE());

#c
select sum(loan_amount) as PMTD_Total_Funded_Amount
from financial_loan
WHERE issue_date BETWEEN DATE_FORMAT(DATE_SUB((SELECT MAX(issue_date) FROM financial_loan), INTERVAL 1 MONTH), '%Y-%m-01')
AND LAST_DAY(DATE_SUB((SELECT MAX(issue_date) FROM financial_loan), INTERVAL 1 MONTH));

#3)Amount Recived
#a
select sum(total_payment) as Total_Amount_Recived
from financial_loan;

#b 
select sum(total_payment) as MTD_Total_Amount_Recived
from financial_loan
WHERE MONTH(issue_date) = MONTH(CURDATE());

#c 
select sum(total_payment) as PMTD_Total_Amount_Recived
from financial_loan
WHERE issue_date BETWEEN DATE_FORMAT(DATE_SUB((SELECT MAX(issue_date) FROM financial_loan), INTERVAL 1 MONTH), '%Y-%m-01')
AND LAST_DAY(DATE_SUB((SELECT MAX(issue_date) FROM financial_loan), INTERVAL 1 MONTH));

#4)Intrest Rate
#a 
select round(avg(int_rate),4) as Avg_Int_Rate
from financial_loan;

#b
select round(avg(int_rate),4) as MTD_Avg_Int_Rate
from financial_loan
WHERE MONTH(issue_date) = MONTH(CURDATE());

#c
select round(avg(int_rate),4) as PMTD_Avg_Int_Rate
from financial_loan
WHERE issue_date BETWEEN DATE_FORMAT(DATE_SUB((SELECT MAX(issue_date) FROM financial_loan), INTERVAL 1 MONTH), '%Y-%m-01')
AND LAST_DAY(DATE_SUB((SELECT MAX(issue_date) FROM financial_loan), INTERVAL 1 MONTH));

#5)DTI (Debt to Income ratio)
#a
select round(avg(dti),4) as Avg_Dti
from financial_loan;

#b 
select round(avg(dti),4) as MTD_Avg_Dti
from financial_loan
WHERE MONTH(issue_date) = MONTH(CURDATE());

#c
select round(avg(dti),4) as PMTD_Avg_Dti
from financial_loan
WHERE issue_date BETWEEN DATE_FORMAT(DATE_SUB((SELECT MAX(issue_date) FROM financial_loan), INTERVAL 1 MONTH), '%Y-%m-01')
AND LAST_DAY(DATE_SUB((SELECT MAX(issue_date) FROM financial_loan), INTERVAL 1 MONTH));

#Good Loan Isuued
#1)
SELECT (COUNT(CASE WHEN loan_status IN ('Fully Paid', 'Current') THEN 1 END) * 100.0 / COUNT(*)) 
AS good_loan_percentage
FROM financial_loan;

#2)
select count(CASE WHEN loan_status IN ('Fully Paid','Current') THEN 1 END) as Good_Loan_Applications 
from financial_loan;

#3)
select sum(case when loan_status in ('Fully Paid','Current') Then loan_amount end)
as Good_Loan_Funded_Amount
from financial_loan;

#4)
select sum(case when loan_status in ('Fully Paid','Current') Then total_payment end)
as Good_Loan_Funded_Amount
from financial_loan;

#Bad Loan Issued
#1)
SELECT (COUNT(CASE WHEN loan_status IN ('charged off') THEN 1 END) * 100.0 / COUNT(*)) 
AS Bad_loan_percentage
FROM financial_loan;

#2)
select count(CASE WHEN loan_status IN ('charged off') THEN 1 END) as Bad_Loan_Applications 
from financial_loan;

#3)
select sum(case when loan_status in ('charged off') Then loan_amount end)
as Bad_Loan_Funded_Amount
from financial_loan;

#4)
select sum(case when loan_status in ('charged off') Then total_payment end)
as Bad_Loan_Funded_Amount
from financial_loan;

#Loan Status
#1)
select loan_status,count(id) as Total_Loans,sum(Loan_amount) as Total_Funded_Amount,
round(count(id) *100 / (select count(*) from financial_loan),2) as Loan_Percentage
from financial_loan
group by loan_status;

#2)
select loan_status,count(id) as Total_Loans,sum(Loan_amount) as Total_Funded_Amount,
round(count(id) *100 / (select count(*) from financial_loan),2) as Loan_Percentage
from financial_loan
where issue_date between  "2021-12-01" and "2021-12-31"
group by loan_status;

#BANK LOAN REPORT | OVERVIEW
#a)
select date_format(issue_date, '%Y-%M') as Month,sum(id) as Total_Number_Of_Application,sum(loan_amount) as Total_Loan_Amount,sum(total_payment) as total_amount_received 
from financial_loan
group by month;

#b)
select address_state as state,sum(id) as Total_Number_Of_Application,sum(loan_amount) as Total_Loan_Amount,sum(total_payment) as total_amount_received 
from financial_loan
group by state;

#c)
select term as term,sum(id) as Total_Number_Of_Application,sum(loan_amount) as Total_Loan_Amount,sum(total_payment) as total_amount_received 
from financial_loan
group by term;

#d)
select emp_length as EMPLOYEE_LENGTH ,sum(id) as Total_Number_Of_Application,sum(loan_amount) as Total_Loan_Amount,sum(total_payment) as total_amount_received 
from financial_loan
group by EMPLOYEE_LENGTH;

#e)
select purpose as purpose,sum(id) as Total_Number_Of_Application,sum(loan_amount) as Total_Loan_Amount,sum(total_payment) as total_amount_received 
from financial_loan
group by purpose;

#f)
select home_ownership as home_ownership,sum(id) as Total_Number_Of_Application,sum(loan_amount) as Total_Loan_Amount,sum(total_payment) as total_amount_received 
from financial_loan
group by home_ownership;

#Miscellaneous | OVERVIEW
#1)
SELECT DATE_FORMAT(issue_date, '%Y-%m') AS month,COUNT(id) AS total_applications
FROM financial_loan
GROUP BY DATE_FORMAT(issue_date, '%Y-%m')
ORDER BY month;

#2)
SELECT DATE_FORMAT(issue_date, '%Y-%m') AS month,SUM(loan_amount) AS total_disbursed
FROM financial_loan
GROUP BY month
ORDER BY month;

#3)
SELECT grade,ROUND(AVG(AVG(int_rate)) OVER (PARTITION BY grade) * 100, 2) AS Grade_interest_rate,
    sub_grade,
    ROUND(AVG(int_rate) * 100, 2) AS Sub_Grade_interest_rate
FROM financial_loan
GROUP BY grade, sub_grade
ORDER BY grade, sub_grade;



