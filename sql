/*  Basic Level -> Q1-Q8 | Intermediate Level -> Q9-Q17 | Advance Level -> Q18-Q32  */

                 -- Basic Level --
-- Q1. Display all customer details.

SELECT * FROM db_customer;

-- Q2. Retrieve customer names and their states.

SELECT name, state
FROM db_customer;

-- Q3. Find all customers whose country is India.

SELECT *
FROM db_customer
WHERE country = 'India';

-- Q4. Display customers whose gender is Female.

SELECT *
FROM db_customer
WHERE gender = 'Female';

-- Q5. Find all distinct subscription plan types.

SELECT DISTINCT plan_type
FROM db_subscription;

-- Q6. Count the total number of customers.

SELECT count(DISTINCT customerid) as total_customers
FROM db_customer;

-- Q7. Find customers whose monthly charges are greater than 10.

SELECT customerid, monthly_charges
FROM db_subscription
WHERE monthly_charges > 10;

-- Q8. Display the top 5 customers with the highest CLTV.

SELECT customerid, cltv
FROM db_subscription
ORDER BY cltv DESC
LIMIT 5;

              --  Intermediate Level  --

-- Q9. Calculate average monthly charges for each subscription plan.

SELECT
    plan_type,
    ROUND(AVG(monthly_charges), 2) AS avg_monthly_charges
FROM db_subscription
GROUP BY plan_type;

-- Q10. Find the total number of customers in each contract type.

SELECT
    contract_type,
    COUNT(DISTINCT customerid) AS total_customers
FROM db_subscription
GROUP BY contract_type;

-- Q11. Calculate average CLTV for each subscription type.

SELECT
    subscription_type,
    ROUND(AVG(cltv), 2) AS avg_cltv
FROM db_subscription
GROUP BY subscription_type;

-- Q12. Find the number of customers who have cancelled their subscriptions.

SELECT
    COUNT(DISTINCT customerid) AS cancelled_customers
FROM db_subscription
WHERE cancellation_date IS NOT NULL;

-- Q13. Display customer names, subscription types, and monthly charges using INNER JOIN.

SELECT
    c.name,
    s.subscription_type,
    s.monthly_charges
FROM db_customer c
INNER JOIN db_subscription s
    ON c.customerid = s.customerid;
    
-- Q14. Find customers who have submitted support complaints.

SELECT DISTINCT
    c.customerid,
    c.name,
    sp.complaint_date
FROM db_customer c
INNER JOIN db_support sp
    ON c.customerid = sp.customerid;

-- Q15. Calculate average CSAT score for customers who have escalated complaints.

SELECT
    ROUND(AVG(csat_score), 2) AS avg_csat_score
FROM db_support
WHERE escalations = 'Y';

-- Q16. Find the number of cancellations for each cancellation reason.

SELECT
    cancellation_reason,
    COUNT(*) AS total_cancellations
FROM db_subscription
WHERE cancellation_date IS NOT NULL
GROUP BY cancellation_reason
ORDER BY total_cancellations DESC;

-- Q17. Identify subscription plans having average CLTV greater than 500.

SELECT
    plan_type,
    ROUND(AVG(cltv), 2) AS avg_cltv
FROM db_subscription
GROUP BY plan_type
HAVING AVG(cltv) > 500;

               -- Advance Level --

-- Q18. Find customers whose CLTV is greater than the overall average CLTV.

SELECT
    customerid,
    cltv
FROM db_subscription
WHERE cltv > (
    SELECT AVG(cltv)
    FROM db_subscription
)
ORDER BY cltv DESC;

-- Q19. Identify customers whose churn score is greater than the average churn score.

SELECT
    customerid,
    churn_score
FROM db_subscription
WHERE churn_score > (
    SELECT AVG(churn_score)
    FROM db_subscription
)
ORDER BY churn_score DESC;

-- Q20. Find the subscription plan with the highest average monthly charges.

SELECT
    plan_type,
    ROUND(AVG(monthly_charges), 2) AS avg_charges
FROM db_subscription
GROUP BY plan_type
ORDER BY avg_charges DESC
LIMIT 1;

-- Q21. Rank customers based on CLTV within each subscription plan using RANK().

SELECT
    customerid,
    plan_type,
    cltv,
    RANK() OVER (
        PARTITION BY plan_type
        ORDER BY cltv DESC
    ) AS cltv_rank
FROM db_subscription;

-- Q22. Categorize customers into High, Medium, and Low Value using CASE WHEN.

SELECT
    customerid,
    cltv,
    CASE
        WHEN cltv > 800 THEN 'High Value'
        WHEN cltv BETWEEN 400 AND 800 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_category
FROM db_subscription;

-- Q23. Find customers who have both cancelled their subscriptions and submitted support complaints.

SELECT DISTINCT
    s.customerid,
    s.cancellation_date,
    sp.complaint_date,
    sp.escalations
FROM db_subscription s
INNER JOIN db_support sp
    ON s.customerid = sp.customerid
WHERE s.cancellation_date IS NOT NULL;

-- Q24. Using a CTE, calculate average CSAT score for each customer and identify customers with an average CSAT below 30.

WITH customer_csat AS (
    SELECT
        customerid,
        AVG(csat_score) AS avg_csat
    FROM db_support
    GROUP BY customerid
)

SELECT
    customerid,
    ROUND(avg_csat, 2) AS avg_csat
FROM customer_csat
WHERE avg_csat < 30;

-- Q25. Find the top 3 customers with the highest churn scores using DENSE_RANK().

WITH ranked_customers AS (
    SELECT
        customerid,
        churn_score,
        DENSE_RANK() OVER (
            ORDER BY churn_score DESC
        ) AS churn_rank
    FROM db_subscription
)

SELECT
    customerid,
    churn_score,
    churn_rank
FROM ranked_customers
WHERE churn_rank <= 3
ORDER BY churn_rank;

-- Q26. Which subscription plan has the highest customer lifetime value?

SELECT
    plan_type,
    ROUND(AVG(cltv), 2) AS avg_cltv
FROM db_subscription
GROUP BY plan_type
ORDER BY avg_cltv DESC
LIMIT 1;

# Q27. Which acquisition channel brings customers with the highest CLTV?

SELECT
    subscription_type,
    ROUND(AVG(cltv), 2) AS avg_cltv,
    COUNT(*) AS total_customers
FROM db_subscription
GROUP BY subscription_type
ORDER BY avg_cltv DESC;

-- Q28. Is monthly or annual subscription associated with more cancellations?

SELECT
    contract_type,
    COUNT(*) AS total_customers,

    SUM(
        CASE
            WHEN cancellation_date IS NOT NULL THEN 1
            ELSE 0
        END
    ) AS cancelled_customers,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN cancellation_date IS NOT NULL THEN 1
                ELSE 0
            END
        ) / COUNT(*), 2
    ) AS cancellation_rate

FROM db_subscription
GROUP BY contract_type;

-- Q29. Do customers with escalated complaints have lower CSAT scores?

SELECT
    escalations,
    COUNT(*) AS total_complaints,
    ROUND(AVG(csat_score), 2) AS avg_csat
FROM db_support
GROUP BY escalations;

-- Q30. Which customers have high churn scores but have not cancelled yet?

SELECT
    customerid,
    churn_score,
    cancellation_date
FROM db_subscription
WHERE churn_score >= 70
AND cancellation_date IS NULL
ORDER BY churn_score DESC;

-- Q31. What are the most common cancellation reasons?

SELECT
    cancellation_reason,
    COUNT(*) AS total_cancellations
FROM db_subscription
WHERE cancellation_reason IS NOT NULL
GROUP BY cancellation_reason
ORDER BY total_cancellations DESC;

-- Q32. Which customers have the highest monthly charges but low CLTV?

SELECT
    customerid,
    monthly_charges,
    cltv
FROM db_subscription
WHERE monthly_charges > (
    SELECT AVG(monthly_charges)
    FROM db_subscription
)
AND cltv < (
    SELECT AVG(cltv)
    FROM db_subscription
)
ORDER BY monthly_charges DESC;


