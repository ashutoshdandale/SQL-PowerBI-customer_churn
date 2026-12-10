use fg;
go 
select*
from  [dbo].[customer];

--Find customers who are likely to leave the company
--Problem: Identify customers who have already churned.

SELECT
    CustomerID,
    Age,
    [Subscription_Type],
    [Contract_Length],
    [Total_Spend],
    Churn
FROM [dbo].[customer]
WHERE Churn = 1;

--Find customers with frequent support calls
--Problem: Identify customers who contact customer support many times.


SELECT
    CustomerID,
    [Support_Calls],
    [Usage_Frequency],
    [Subscription_Type],
    Churn
FROM [dbo].[customer]
WHERE [Support_Calls] >= 5
ORDER BY [Support_Calls] DESC;

--Find customers with payment delays
--Problem: Identify customers who have delayed their payments.
SELECT
    CustomerID,
    [Payment_Delay],
    [Total_Spend],
    [Subscription_Type],
    Churn
FROM  [dbo].[customer]
WHERE [Payment_Delay] > 15
ORDER BY [Payment_Delay] DESC;


--Find customers with low usage frequency
--Problem: Identify customers who are not using the company's services frequently.

SELECT
    CustomerID,
    [Usage_Frequency],
    Tenure,
    [Subscription_Type],
    Churn
FROM [dbo].[customer]
WHERE [Usage_Frequency] < 5
ORDER BY [Usage_Frequency] ASC;

--Calculate churn percentage
--Problem: Find what percentage of customers have left the company.

SELECT
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END) AS Churned_Customers,
    SUM(CASE WHEN Churn = 0 THEN 1 ELSE 0 END) AS Active_Customers,
    CAST(
        100.0 * SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS Churn_Percentage
FROM [dbo].[customer];



