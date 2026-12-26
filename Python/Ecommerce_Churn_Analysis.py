# E-Commerce Customer Churn & Revenue Analytics
# Author: Mokshagna Sompalli
# Tools: Python (Pandas, Matplotlib)

import pandas as pd
import matplotlib.pyplot as plt

# 1. Load Dataset
df = pd.read_csv('Dataset/Ecommerce_Customer_Churn.csv')

print("--- Dataset Overview ---")
print(df.info())
print("\nFirst 5 Rows:")
print(df.head())

# 2. Data Cleaning & Feature Engineering
df['Churn_Flag'] = df['Churned'].map({'Yes': 1, 'No': 0})

# 3. Overall KPIs
total_customers = len(df)
churned_customers = df['Churn_Flag'].sum()
churn_rate = (churned_customers / total_customers) * 100
avg_spend = df['MonthlySpend'].mean()
revenue_lost = df[df['Churned'] == 'Yes']['MonthlySpend'].sum()

print("\n--- Overall Business KPIs ---")
print(f"Total Customers     : {total_customers}")
print(f"Churned Customers   : {churned_customers}")
print(f"Churn Rate          : {churn_rate:.2f}%")
print(f"Avg Monthly Spend   : ₹{avg_spend:,.2f}")
print(f"Monthly Revenue Lost: ₹{revenue_lost:,.2f}")

# 4. City-Wise Churn & Delivery Analysis
city_summary = df.groupby('City').agg(
    Total_Customers=('CustomerID', 'count'),
    Churned_Count=('Churn_Flag', 'sum'),
    Churn_Rate_Pct=('Churn_Flag', lambda x: round(x.mean() * 100, 2)),
    Avg_Monthly_Spend=('MonthlySpend', lambda x: round(x.mean(), 2)),
    Avg_Delivery_Days=('AvgDeliveryDays', lambda x: round(x.mean(), 2))
).sort_values(by='Churn_Rate_Pct', ascending=False)

print("\n--- City-Wise Summary ---")
print(city_summary)

# 5. Category-Wise Churn Analysis
cat_summary = df.groupby('PreferredCategory').agg(
    Total_Customers=('CustomerID', 'count'),
    Churned_Count=('Churn_Flag', 'sum'),
    Churn_Rate_Pct=('Churn_Flag', lambda x: round(x.mean() * 100, 2))
).sort_values(by='Churn_Rate_Pct', ascending=False)

print("\n--- Category-Wise Summary ---")
print(cat_summary)

# 6. Visualizations
plt.figure(figsize=(10, 5))
city_summary['Churn_Rate_Pct'].plot(kind='bar', color='#0F4C81', edgecolor='black')
plt.title('Customer Churn Rate (%) by City', fontsize=14, fontweight='bold')
plt.xlabel('City', fontsize=12)
plt.ylabel('Churn Rate (%)', fontsize=12)
plt.xticks(rotation=25)
plt.grid(axis='y', linestyle='--', alpha=0.7)
plt.tight_layout()
plt.savefig('Screenshots/city_churn_rate.png')
print("\nSaved chart: Screenshots/city_churn_rate.png")

plt.figure(figsize=(10, 5))
cat_summary['Churn_Rate_Pct'].sort_values().plot(kind='barh', color='#2E75B6', edgecolor='black')
plt.title('Customer Churn Rate (%) by Category', fontsize=14, fontweight='bold')
plt.xlabel('Churn Rate (%)', fontsize=12)
plt.ylabel('Preferred Category', fontsize=12)
plt.grid(axis='x', linestyle='--', alpha=0.7)
plt.tight_layout()
plt.savefig('Screenshots/category_churn_rate.png')
print("Saved chart: Screenshots/category_churn_rate.png")
