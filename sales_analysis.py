import pandas as pd

# Sales dataset
data = {
    "Product": ["Laptop", "Mobile", "Tablet", "Laptop", "Mobile"],
    "Category": ["Electronics", "Electronics", "Electronics", "Electronics", "Electronics"],
    "Quantity": [2, 5, 3, 1, 4],
    "Price": [50000, 15000, 20000, 50000, 15000]
}

# Create DataFrame
df = pd.DataFrame(data)

# Calculate total sales
df["Total_Sales"] = df["Quantity"] * df["Price"]

# Display sales data
print("SALES DATA ANALYSIS")
print(df)

# Total revenue
print("\nTotal Revenue:", df["Total_Sales"].sum())

# Product-wise sales
print("\nProduct-wise Sales:")
print(df.groupby("Product")["Total_Sales"].sum())

# Best selling product
print("\nBest Selling Product:")
print(df.groupby("Product")["Quantity"].sum().idxmax())
