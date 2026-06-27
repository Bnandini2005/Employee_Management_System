CREATE DATABASE DS;
USE DS;
CREATE TABLE JobDepartment (
    Job_ID INT PRIMARY KEY,
    jobdept VARCHAR(50),
    name VARCHAR(100),
    description TEXT,
    salaryrange VARCHAR(50)
);
SELECT * FROM JOBDEPARTMENT;

-- Table 2: Salary/Bonus
CREATE TABLE SalaryBonus (
    salary_ID INT PRIMARY KEY,
    Job_ID INT,
    amount DECIMAL(10,2),
    annual DECIMAL(10,2),
    bonus DECIMAL(10,2),
    CONSTRAINT fk_salary_job FOREIGN KEY (job_ID) REFERENCES JobDepartment(Job_ID)
        ON DELETE CASCADE ON UPDATE CASCADE
);
SELECT * FROM SalaryBonus;
-- Table 3: Employee
CREATE TABLE Employee (
    emp_ID INT PRIMARY KEY,
    firstname VARCHAR(50),
    lastname VARCHAR(50),
    gender VARCHAR(10),
    age INT,
    contact_add VARCHAR(100),
    emp_email VARCHAR(100) UNIQUE,
    emp_pass VARCHAR(50),
    Job_ID INT,
    CONSTRAINT fk_employee_job FOREIGN KEY (Job_ID)
        REFERENCES JobDepartment(Job_ID)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);
SELECT * FROM employee;

-- Table 4: Qualification
CREATE TABLE Qualification (
    QualID INT PRIMARY KEY,
    Emp_ID INT,
    Position VARCHAR(50),
    Requirements VARCHAR(255),
    Date_In DATE,
    CONSTRAINT fk_qualification_emp FOREIGN KEY (Emp_ID)
        REFERENCES Employee(emp_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
select * from qualification;

-- Table 5: Leaves
CREATE TABLE Leaves (
    leave_ID INT PRIMARY KEY,
    emp_ID INT,
    date DATE,
    reason TEXT,
    CONSTRAINT fk_leave_emp FOREIGN KEY (emp_ID) REFERENCES Employee(emp_ID)
        ON DELETE CASCADE ON UPDATE CASCADE
);
SELECT* FROM LEAVES;
-- Table 6: Payroll
CREATE TABLE Payroll (
    payroll_ID INT PRIMARY KEY,
    emp_ID INT,
    job_ID INT,
    salary_ID INT,
    leave_ID INT,
    date DATE,
    report TEXT,
    total_amount DECIMAL(10,2),
    CONSTRAINT fk_payroll_emp FOREIGN KEY (emp_ID) REFERENCES Employee(emp_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_payroll_job FOREIGN KEY (job_ID) REFERENCES JobDepartment(job_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_payroll_salary FOREIGN KEY (salary_ID) REFERENCES SalaryBonus(salary_ID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_payroll_leave FOREIGN KEY (leave_ID) REFERENCES Leaves(leave_ID)
        ON DELETE SET NULL ON UPDATE CASCADE
);
SELECT * FROM PAYROLL;
-- How many unique employees are currently in the system?
SELECT COUNT(DISTINCT EMP_iD) AS unique_employees
FROM employee;
-- THE UNIQUE EMPLOYEES ARE 60
-- Which departments have the highest number of employees?
SELECT MAX(name)
FROM JOBDEPARTMENT;
-- What is the average salary per department?
SELECT
    J.JobDept,
    ROUND(AVG(P.Total_Amount), 2) AS Avg_Salary
FROM JobDepartment J
JOIN Payroll P
    ON J.Job_ID = P.Job_ID
GROUP BY J.JobDept
ORDER BY Avg_Salary DESC; 
-- Who are the top 5 highest-paid employees?
SELECT
    J.JobDept,
    ROUND(MAX(P.Total_Amount), 2) AS MAX_Salary
FROM JobDepartment J
JOIN Payroll P
    ON J.Job_ID = P.Job_ID
GROUP BY J.JobDept
ORDER BY MAX_Salary DESC; 
-- What is the total salary expenditure across the company?
SELECT * FROM SALARYBONUS ;
SELECT SUM(ANNUAL) AS TOTAL_SALARY_EXPENDITURE
FROM SALARYBONUS;
-- total salary expendirure is 2778000.00
-- 2. JOB ROLE AND DEPARTMENT ANALYSIS
-- How many different job roles exist in each department?
SELECT * FROM JOBDEPARTMENT;
SELECT  jobdept,count(name)
From jobdepartment
group by jobdept;
-- What is the average salary range per department?
SELECT * FROM jobdepartment;
SELECT 
    j.JobDept AS Department,
    MIN(p.total_amount) AS Min_Salary,
    MAX(p.total_amount) AS Max_Salary,
    ROUND(AVG(p.total_amount), 2) AS Avg_Salary
FROM JobDepartment j
JOIN Payroll p
    ON j.Job_ID = p.Job_ID
GROUP BY j.JobDept
ORDER BY Avg_Salary DESC;
-- Which job roles offer the highest salary?

SELECT * FROM PAYROLL;
SELECT * FROM JOBDEPARTMENT;
SELECT J.NAME ,MAX(P.TOTAL_AMOUNT) AS HIGHEST_SALARY
FROM JOBDEPARTMENT J
JOIN PAYROLL P  
    ON J.JOB_ID=P.JOB_ID
GROUP BY J.NAME
ORDER BY HIGHEST_SALARY DESC;
-- Which departments have the highest total salary allocation?
SELECT * FROM JOBDEPARTMENT;
SELECT * FROM PAYROLL;
SELECT JOBDEPT,SUM(TOTAL_AMOUNT) AS HIGHESTSALARY
FROM JobDepartment j
JOIN Payroll p
    ON j.Job_ID = p.Job_ID
GROUP BY j.JobDept
ORDER BY HIGHESTSALARY DESC;
-- QUALIFICATION AND SKILLS ANALYSIS
-- How many employees have at least one qualification listed?
SELECT * FROM QUALIFICATION;
SELECT COUNT(DISTINCT EMP_ID) AS EMPLOYEES_WIYH_QUALIFICATION
FROM QUALIFICATION;
-- 60 EMPLOYEES HAS THE ATLEAST ONE QUALIFICATION
-- Which positions require the most qualifications?
SELECT * FROM QUALIFICATION;
SELECT 
    P.Position,
    COUNT(q.QualID) AS Qualification_Count
FROM QUALIFICATION
JOIN Qualification q
    ON P.Position_ID = q.Position_ID
GROUP BY P.Position_ID, P.Position_Name
ORDER BY Qualification_Count DESC;

-- Which employees have the highest number of qualifications?
SELECT * FROM QUALIFICATION;
SELECT * FROM EMPLOYEE;
SELECT POSITION,COUNT(*) AS "HIGHEST NUMBER  OF QUALIFICATION"
FROM QUALIFICATION
GROUP BY position
ORDER BY "HIGHEST NUMBER OF QUALIFICATION" DESC;
    
-- 4. LEAVE AND ABSENCE PATTERNS
-- Which year had the most employees taking leaves?
select * from leaves;
SELECT YEAR(DATE) AS LEAVE_YEAR,COUNT(DISTINCT LEAVE_ID) AS EMPLOYEES_ON_LEAVE
FROM LEAVES
GROUP BY YEAR(DATE)
ORDER BY EMPLOYEES_ON_LEAVE;
-- 60 EMPLOYEES ON LEAVE
-- What is the average number of leave days taken by its employees per department?
SELECT * FROM LEAVES;
SELECT  * FROM EMPLOYEE;
SELECT * FROM JOBDEPARTMENT;
SELECT 
    J.JOBDEPT,
    ROUND(COUNT(L.LEAVE_ID) * 1.0 / COUNT(DISTINCT E.EMP_ID), 2) AS AVG_LEAVES
FROM EMPLOYEE E
JOIN LEAVES L
    ON E.EMP_ID = L.EMP_ID
JOIN JOBDEPARTMENT J
    ON E.JOB_ID = J.JOB_ID
GROUP BY J.JOBDEPT;
    
-- Which employees have taken the most leaves?

SELECT * FROM EMPLOYEE;
SELECT * FROM LEAVES;
SELECT 
    e.Emp_ID,
    e.firstname,
    COUNT(l.Leave_ID) AS Total_Leaves
FROM Employee e
JOIN Leaves l
    ON e.Emp_ID = l.Emp_ID
GROUP BY e.Emp_ID, e.firstname
ORDER BY Total_Leaves DESC;
-- What is the total number of leave days taken company-wide?
SELECT * FROM LEAVES;
SELECT COUNT(DATE) AS TOTAL_LEAVE_DAYS
FROM LEAVES;
-- TOTAL LEAVE DAYS ARE 60
-- How do leave days correlate with payroll amounts?
SELECT * FROM LEAVES;
SELECT * FROM PAYROLL;
SELECT 
    L.EMP_ID,
    COUNT(DISTINCT L.LEAVE_ID) AS TOTAL_LEAVES,
    P.TOTAL_AMOUNT
FROM LEAVES L
JOIN PAYROLL P 
    ON L.EMP_ID = P.EMP_ID
GROUP BY L.EMP_ID, P.TOTAL_AMOUNT;
-- 5. PAYROLL AND COMPENSATION ANALYSIS
-- What is the total monthly payroll processed?
SELECT YEAR(DATE) AS YEAR,MONTH(DATE) AS MONTH,SUM(TOTAL_AMOUNT) AS TOTAL_AMOUNT_PAYROLL
FROM PAYROLL
GROUP BY  YEAR(DATE), MONTH(DATE)
ORDER BY YEAR,MONTH;
-- What is the average bonus given per department?
SELECT * FROM SALARYBONUS;
SELECT * FROM JOBDEPARTMENT;
SELECT J.JOBDEPT AS DEPARTMENT,ROUND(AVG(B.BONUS),2) AS AVERAGE_BONUS
FROM SALARYBONUS B
JOIN JOBDEPARTMENT AS J ON J.JOB_ID=B.JOB_ID
GROUP BY J.JOBDEPT
ORDER BY AVERAGE_BONUS DESC;
-- Which department receives the highest total bonuses?
SELECT * FROM SALARYBONUS;
SELECT * FROM JOBDEPARTMENT;
SELECT J.JOBDEPT AS DEPARTMENT,MAX(BONUS) AS HIGHEST_TOTAL_BONUSES
FROM JOBDEPARTMENT J
JOIN SALARYBONUS S ON J.JOB_ID=S.JOB_ID
GROUP BY J.JOBDEPT;
-- What is the average value of total_amount after considering leave deductions?

SELECT * FROM PAYROLL;
SELECT ROUND(AVG(TOTAL_AMOUNT),2) AS AVG_AMOUNT_AFTER_LEAVE_DETECTION
FROM PAYROLL;



