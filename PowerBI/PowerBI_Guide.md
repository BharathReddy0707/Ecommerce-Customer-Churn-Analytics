# Power BI Dashboard Guide – E-Commerce Customer Churn Analytics

## 1. Data Source
- Import `Dataset/Ecommerce_Customer_Churn.csv` into Power BI Desktop.

## 2. Key DAX Measures
```dax
Total Customers = COUNTROWS(Ecommerce_Customer_Churn)

Churned Customers = 
CALCULATE(
    COUNTROWS(Ecommerce_Customer_Churn),
    Ecommerce_Customer_Churn[Churned] = "Yes"
)

Active Customers = [Total Customers] - [Churned Customers]

Churn Rate % = DIVIDE([Churned Customers], [Total Customers], 0)

Avg Monthly Spend = AVERAGE(Ecommerce_Customer_Churn[MonthlySpend])

Monthly Revenue Lost = 
CALCULATE(
    SUM(Ecommerce_Customer_Churn[MonthlySpend]),
    Ecommerce_Customer_Churn[Churned] = "Yes"
)
