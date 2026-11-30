create database loan_default_analysis;
use loan_default_analysis;

SELECT COUNT(*) FROM loan;

#**Main Business Question:**

#“Which customer segments have the highest loan default probability, and which applications should the credit team manually review?”

## **Part 1: Basic Loan Analysis**

# **Q1. How many total loan applications are present in the dataset?**
select count(*)as total_loan_applications from loan;

# **Q2. How many loans have defaulted and how many have not defaulted?**
select  case
 when loan_status=1 then 'default'
 else 'non-default'
 end as loan_category,
 count(*) as total_loans from loan
 group by loan_status;

# **Q3. What is the overall loan default rate?**
select round(sum(case when loan_status=1 then 1 else 0 end)*100.0/count(*),2)as default_rate_percentage
from loan;

# **Q4. What is the total loan amount?**
select sum(loan_amnt)as total_loan_amount from loan;

# **Q5. What is the average loan amount?**
select avg(loan_amnt) as average_loan_amount from loan;

## **Part 2: Customer Segment Analysis**

# **Q6. Which loan grade has the highest default rate?**
select  loan_grade,round (avg(loan_status) * 100, 2) AS default_rate  from loan
 group by loan_grade
order by  default_rate desc;

# **Q7. Which home ownership category has the highest default rate?**
select  person_home_ownership,round (avg(loan_status) * 100, 2) as default_rate from loan
 group by  person_home_ownership
order by  default_rate desc;

# **Q8. How does employment length relate to loan default rates?**
select person_emp_length,round(avg(loan_status) * 100, 2) as default_rate from loan
group by person_emp_length
order by  person_emp_length;

# **Q9. Which loan purpose has the highest number of defaults?**
select loan_intent, count(*) as defaulted_loans from loan
where loan_status=1
group by loan_intent
order by defaulted_loans desc;

# **Q10. How does average income differ between defaulted and non-defaulted applicants?**
SELECT
    CASE
        WHEN loan_status = 1 THEN 'Default'
        ELSE 'Non-Default'
    END AS loan_category,
    ROUND(AVG(person_income), 2) AS average_income
FROM loan
GROUP BY loan_status;
## **Part 3: Loan Risk Analysis**

# **Q11. How does the average interest rate vary across loan grades?**
select loan_grade, round(avg(loan_int_rate),2) as average_interest_rate from loan 
group by loan_grade
order by average_interest_rate desc;

# **Q12. How does loan-to-income ratio relate to loan default rates?**
SELECT
    CASE
        WHEN loan_percent_income <= 0.10 THEN '0-10%'
        WHEN loan_percent_income <= 0.20 THEN '10-20%'
        WHEN loan_percent_income <= 0.30 THEN '20-30%'
        WHEN loan_percent_income <= 0.40 THEN '30-40%'
        ELSE 'Above 40%'
    END AS income_ratio,
    ROUND(AVG(loan_status) * 100, 2) AS default_rate
FROM loan
GROUP BY income_ratio
ORDER BY default_rate DESC;
# **Q13. How does previous credit default history relate to loan default rates?**
select  cb_person_default_on_file,round(avg(loan_status) * 100, 2) as default_rate from loan
 group by  cb_person_default_on_file;

# **Q14. Which applicant income group has the highest loan default rate?**
SELECT
    CASE
        WHEN person_income <= 25000 THEN 'Low Income'
        WHEN person_income <= 50000 THEN 'Medium Income'
        WHEN person_income <= 75000 THEN 'High Income'
        ELSE 'Very High Income'
    END AS income_group,

    COUNT(*) AS total_applications,
    SUM(loan_status) AS defaulted_loans,
    ROUND(AVG(loan_status) * 100, 2) AS default_rate

FROM loan

GROUP BY income_group

ORDER BY FIELD(
    income_group,
    'Low Income',
    'Medium Income',
    'High Income',
    'Very High Income'
);

# **Q15. How does the average loan amount differ between defaulted and non-defaulted loans?**
select case 
when loan_status = 1 Then 'Default'
else 'Non-Default'
end as loan_category,
round(avg(loan_amnt), 2) as average_loan_amount from loan
group by loan_status;

## **Part 4: Manual Review Analysis**

# **Q16. Which applications have a high loan-to-income ratio (greater than 40%)?**
select person_age,person_income,loan_amnt,loan_percent_income,loan_grade,loan_int_rate,loan_status
from loan
where loan_percent_income > 0.40
order by loan_percent_income desc;

# **Q17. Which applications have a high interest rate?**
select person_age,person_income,loan_amnt,loan_grade,loan_int_rate,loan_percent_income,loan_status
from loan
where loan_int_rate >= 15
order by loan_int_rate desc;

# **Q18. Which applications belong to higher-risk loan grades?**
select person_age,person_income,loan_amnt,loan_grade,loan_int_rate,loan_percent_income,loan_status from loan 
where loan_grade in('D', 'E', 'F', 'G')
order by loan_grade;

# **Q19. Which applications meet multiple sample risk conditions?**
select  * from loan
where
    (loan_percent_income > 0.40) +
    (loan_int_rate >= 15) +
    (loan_grade in ('D','E','F','G')) >= 2;
    
# Q20. How many applications should be flagged for manual review based on the defined sample risk conditions?**
select count(*) AS manual_review_count from loan
where
    (loan_percent_income > 0.40) +
    (loan_int_rate >= 15) +
    (loan_grade in ('D','E','F','G')) >= 2;
    
   




