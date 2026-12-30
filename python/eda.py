
import pandas as pd
import numpy as np

# Load the cleaned sales dataset
file_path = "excel/sales_cleaning.xlsx"

df = pd.read_excel(file_path, usecols="A:U")

# Display basic information
print("Dataset loaded successfully!")
print("Shape:", df.shape)

print("\nFirst 5 rows:")
print(df.head())


# 1. Display all column names
print("\nColumn Names:")
print(df.columns.tolist())

# 2. Check data types and non-null counts
print("\nDataset Information:")
df.info()

# 3. Count missing values in each column
print("\nMissing Values:")
print(df.isnull().sum())

# 4. Generate statistical summary
print("\nStatistical Summary:")
print(df.describe())


# Check duplicate records

print("\nDuplicate Analysis:")

# Duplicate Row IDs
print("Duplicate Row IDs:", df["Row ID"].duplicated().sum())

# Completely duplicated rows
print("Fully Duplicate Rows:", df.duplicated().sum())

# Duplicate Order IDs (legitimate because one order can contain multiple products)
print("Unique Orders:", df["Order ID"].nunique())


# Business KPI Analysis

total_sales = df["Sales"].sum()
total_profit = df["Profit"].sum()
total_quantity = df["Quantity"].sum()
total_orders = df["Order ID"].nunique()

average_order_value = total_sales / total_orders
profit_margin = (total_profit / total_sales) * 100

print("\n========== BUSINESS KPI REPORT ==========")

print(f"Total Sales: ${total_sales:,.2f}")
print(f"Total Profit: ${total_profit:,.2f}")
print(f"Total Quantity Sold: {total_quantity:,}")
print(f"Total Orders: {total_orders:,}")
print(f"Average Order Value: ${average_order_value:,.2f}")
print(f"Profit Margin: {profit_margin:.2f}%")


# Sales and Profit by Category

category_analysis = df.groupby("Category").agg(
    Total_Sales=("Sales", "sum"),
    Total_Profit=("Profit", "sum"),
    Total_Quantity=("Quantity", "sum")
).sort_values(by="Total_Sales", ascending=False)

print("\n========== CATEGORY PERFORMANCE ==========")
print(category_analysis.round(2))


# Sub-Category Performance

subcategory_analysis = df.groupby("Sub-Category").agg(
    Total_Sales=("Sales", "sum"),
    Total_Profit=("Profit", "sum"),
    Total_Quantity=("Quantity", "sum")
).sort_values(by="Total_Profit", ascending=True)

print("\n========== SUB-CATEGORY PERFORMANCE ==========")
print(subcategory_analysis.round(2))


# Regional Performance Analysis

region_analysis = df.groupby("Region").agg(
    Total_Sales=("Sales", "sum"),
    Total_Profit=("Profit", "sum"),
    Total_Orders=("Order ID", "nunique"),
    Total_Quantity=("Quantity", "sum")
).sort_values(by="Total_Sales", ascending=False)

print("\n========== REGIONAL PERFORMANCE ==========")
print(region_analysis.round(2))

# Yearly Sales and Profit Analysis

df["Year"] = df["Order Date"].dt.year

yearly_analysis = df.groupby("Year").agg(
    Total_Sales=("Sales", "sum"),
    Total_Profit=("Profit", "sum"),
    Total_Orders=("Order ID", "nunique")
)

print("\n========== YEARLY PERFORMANCE ==========")
print(yearly_analysis.round(2))

# Customer Segment Analysis

segment_analysis = df.groupby("Segment").agg(
    Total_Sales=("Sales", "sum"),
    Total_Profit=("Profit", "sum"),
    Total_Orders=("Order ID", "nunique"),
    Total_Quantity=("Quantity", "sum")
).sort_values(by="Total_Sales", ascending=False)

print("\n========== CUSTOMER SEGMENT PERFORMANCE ==========")
print(segment_analysis.round(2))

# Shipping Mode Analysis

shipping_analysis = df.groupby("Ship Mode").agg(
    Total_Sales=("Sales", "sum"),
    Total_Profit=("Profit", "sum"),
    Total_Orders=("Order ID", "nunique"),
    Average_Discount=("Discount", "mean")
).sort_values(by="Total_Sales", ascending=False)

print("\n========== SHIPPING MODE PERFORMANCE ==========")
print(shipping_analysis.round(2))

# Export Analysis Results

category_analysis.to_csv("output/category_analysis.csv")
subcategory_analysis.to_csv("output/subcategory_analysis.csv")
region_analysis.to_csv("output/region_analysis.csv")
yearly_analysis.to_csv("output/yearly_analysis.csv")
segment_analysis.to_csv("output/segment_analysis.csv")
shipping_analysis.to_csv("output/shipping_analysis.csv")

print("\nAll analysis reports exported successfully!")