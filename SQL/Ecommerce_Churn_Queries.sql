-- E-Commerce Customer Churn & Revenue Analytics
-- Author: Mokshagna Sompalli

-- 1. Create Table
CREATE TABLE Ecommerce_Customer_Churn (
    CustomerID VARCHAR(10) PRIMARY KEY,
    Gender VARCHAR(10),
    Age INT,
    City VARCHAR(30),
    TenureMonths INT,
    PreferredCategory VARCHAR(30),
    OrderCount INT,
    MonthlySpend INT,
    DiscountUsed VARCHAR(5),
    AvgDeliveryDays DECIMAL(3,1),
    SatisfactionScore INT,
    Churned VARCHAR(5)
);

-- 2. Overall Customer Churn & Revenue Summary
SELECT 
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churned = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(100.0 * SUM(CASE WHEN Churned = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS Churn_Rate_Pct,
    ROUND(AVG(MonthlySpend), 2) AS Avg_Monthly_Spend,
    SUM(CASE WHEN Churned = 'Yes' THEN MonthlySpend ELSE 0 END) AS Monthly_Revenue_Lost
FROM Ecommerce_Customer_Churn;

-- 3. City-Wise Churn Rate, Avg Spend & Delivery Days
SELECT 
    City,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churned = 'Yes' THEN 1 ELSE 0 END) AS Churned_Count,
    ROUND(100.0 * SUM(CASE WHEN Churned = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS Churn_Rate_Pct,
    ROUND(AVG(MonthlySpend), 2) AS Avg_Monthly_Spend,
    ROUND(AVG(AvgDeliveryDays), 2) AS Avg_Delivery_Days
FROM Ecommerce_Customer_Churn
GROUP BY City
ORDER BY Churn_Rate_Pct DESC;

-- 4. Churn Analysis by Preferred Category
SELECT 
    PreferredCategory,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churned = 'Yes' THEN 1 ELSE 0 END) AS Churned_Count,
    ROUND(100.0 * SUM(CASE WHEN Churned = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS Churn_Rate_Pct
FROM Ecommerce_Customer_Churn
GROUP BY PreferredCategory
ORDER BY Churn_Rate_Pct DESC;

-- 5. Impact of Delivery Time & Satisfaction Score on Churn
SELECT 
    Churned,
    ROUND(AVG(AvgDeliveryDays), 2) AS Avg_Delivery_Days,
    ROUND(AVG(SatisfactionScore), 2) AS Avg_Satisfaction_Score,
    ROUND(AVG(TenureMonths), 2) AS Avg_Tenure_Months
FROM Ecommerce_Customer_Churn
GROUP BY Churned;

-- 6. Discount Usage vs. Churn Rate
SELECT 
    DiscountUsed,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churned = 'Yes' THEN 1 ELSE 0 END) AS Churned_Count,
    ROUND(100.0 * SUM(CASE WHEN Churned = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS Churn_Rate_Pct
FROM Ecommerce_Customer_Churn
GROUP BY DiscountUsed;
