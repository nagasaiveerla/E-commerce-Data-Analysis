import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns

# --- 1. Data Extraction ---

# Define file paths
users_file = "/home/ubuntu/upload/users_data.csv"
products_file = "/home/ubuntu/upload/products_data.csv"
orders_file = "/home/ubuntu/upload/orders_data.csv"
payments_file = "/home/ubuntu/upload/payments_data.xlsx"
reviews_file = "/home/ubuntu/upload/reviews_data.xlsx"
clv_file = "/home/ubuntu/upload/Customer_Lifetime_Value.csv"
inventory_file = "/home/ubuntu/upload/Product_Inventory_Report.csv"

# Load datasets
try:
    users_df = pd.read_csv(users_file)
    products_df = pd.read_csv(products_file)
    orders_df = pd.read_csv(orders_file)
    payments_df = pd.read_excel(payments_file)
    reviews_df = pd.read_excel(reviews_file)
    clv_df = pd.read_csv(clv_file)
    inventory_df = pd.read_csv(inventory_file)
    print("All datasets loaded successfully.")
except Exception as e:
    print(f"Error loading data: {e}")

# Display first few rows of each DataFrame
print("\nUsers Data:")
print(users_df.head())
print("\nProducts Data:")
print(products_df.head())
print("\nOrders Data:")
print(orders_df.head())
print("\nPayments Data:")
print(payments_df.head())
print("\nReviews Data:")
print(reviews_df.head())
print("\nCustomer Lifetime Value Data:")
print(clv_df.head())
print("\nProduct Inventory Report Data:")
print(inventory_df.head())

# --- 2. Data Transformation (ETL) ---

# Users Data: Clean invalid emails and assign UserID
users_df["Email"] = users_df["Email"].apply(lambda x: x if "@" in str(x) and "." in str(x) else np.nan)
users_df.dropna(subset=["Email"], inplace=True)
# Create a UserID for users_df based on a mapping from orders_df
email_to_userid = orders_df[["Email", "UserID"]].drop_duplicates().set_index("Email")["UserID"]
users_df["UserID"] = users_df["Email"].map(email_to_userid)
users_df.dropna(subset=["UserID"], inplace=True)
users_df["UserID"] = users_df["UserID"].astype(int)
print("\nCleaned Users Data:")
print(users_df.head())

# Products Data: Handle 'free' price and 'unknown' stock quantity, and add ProductID
products_df["Price"] = products_df["Price"].replace("free", 0).astype(float)
products_df["StockQuantity"] = products_df["StockQuantity"].replace("unknown", np.nan).astype(float)
products_df["StockQuantity"].fillna(products_df["StockQuantity"].median(), inplace=True)
products_df["ProductID"] = products_df.index + 1  # Assign a simple ProductID
print("\nCleaned Products Data:")
print(products_df.head())

# Orders Data: Convert OrderDate to datetime, handle invalid dates and missing TotalAmount
orders_df["OrderDate"] = pd.to_datetime(orders_df["OrderDate"], errors='coerce')
orders_df.dropna(subset=["OrderDate"], inplace=True)
orders_df["TotalAmount"].fillna(orders_df["TotalAmount"].median(), inplace=True)
print("\nCleaned Orders Data:")
print(orders_df.head())

# Payments Data: Convert PaymentDate to datetime, handle invalid methods and missing dates
payments_df["PaymentDate"] = pd.to_datetime(payments_df["PaymentDate"], errors='coerce')
payments_df.dropna(subset=["PaymentDate"], inplace=True)
payments_df = payments_df[payments_df["PaymentMethod"] != 'InvalidMethod']
print("\nCleaned Payments Data:")
print(payments_df.head())

# Reviews Data: Handle invalid ratings
reviews_df["Rating"] = pd.to_numeric(reviews_df["Rating"], errors='coerce')
reviews_df.dropna(subset=["Rating"], inplace=True)
reviews_df["Rating"] = reviews_df["Rating"].astype(int)
print("\nCleaned Reviews Data:")
print(reviews_df.head())

# --- 3. Data Analysis ---

# 3.1. Total Revenue Over Time
orders_df["OrderMonth"] = orders_df["OrderDate"].dt.to_period('M')
monthly_revenue = orders_df.groupby("OrderMonth")["TotalAmount"].sum().reset_index()
monthly_revenue["OrderMonth"] = monthly_revenue["OrderMonth"].astype(str)

plt.figure(figsize=(12, 6))
sns.lineplot(x="OrderMonth", y="TotalAmount", data=monthly_revenue)
plt.title('Total Revenue Over Time')
plt.xlabel('Month')
plt.ylabel('Total Revenue')
plt.xticks(rotation=45)
plt.grid(True)
plt.tight_layout()
plt.savefig('total_revenue_over_time.png')
plt.close() # Close the plot to free up memory

# 3.2. Average Order Value (AOV)
aov = orders_df["TotalAmount"].mean()
print(f"\nAverage Order Value (AOV): ${aov:.2f}")

# 3.3. Top 10 Products by Revenue (requires joining orders and products)
# First, ensure ProductID is available in orders_df or can be inferred/joined.
# For this example, let's assume a simplified scenario or a direct join if possible.
# If orders_df does not have ProductID, we need to infer it or use a more complex data model or additional data.
# For now, let's assume a direct join is possible for demonstration, or skip if not.
# Since orders_data.csv doesn't have ProductID, we cannot directly calculate product revenue from orders_df.
# This part would require a more complex data model or additional data.
# Let's focus on what we can do with the current data.

# 3.4. Top 10 Customers by Total Spending
customer_spending = orders_df.groupby("UserID")["TotalAmount"].sum().reset_index()
top_customers = customer_spending.sort_values(by="TotalAmount", ascending=False).head(10)

# Merge with users_df to get UserNames
top_customers_details = pd.merge(top_customers, users_df, on="UserID", how="left")
print("\nTop 10 Customers by Total Spending:")
print(top_customers_details[["UserName", "TotalAmount"]])

plt.figure(figsize=(12, 6))
sns.barplot(x="UserName", y="TotalAmount", data=top_customers_details)
plt.title('Top 10 Customers by Total Spending')
plt.xlabel('Customer')
plt.ylabel('Total Spending')
plt.xticks(rotation=45)
plt.tight_layout()
plt.savefig('top_10_customers_spending.png')
plt.close() # Close the plot to free up memory

# 3.5. Product Category Inventory (from Product_Inventory_Report.csv)
print("\nProduct Category Inventory:")
print(inventory_df.sort_values(by="Inventory", ascending=False))

plt.figure(figsize=(12, 6))
sns.barplot(x="Category", y="Inventory", data=inventory_df.sort_values(by="Inventory", ascending=False))
plt.title('Product Category Inventory')
plt.xlabel('Category')
plt.ylabel('Inventory')
plt.xticks(rotation=45)
plt.tight_layout()
plt.savefig('product_category_inventory.png')
plt.close() # Close the plot to free up memory

# 3.6. Payment Method Distribution
payment_method_dist = payments_df["PaymentMethod"].value_counts().reset_index()
payment_method_dist.columns = ["PaymentMethod", "Count"]
print("\nPayment Method Distribution:")
print(payment_method_dist)

plt.figure(figsize=(8, 8))
plt.pie(payment_method_dist["Count"], labels=payment_method_dist["PaymentMethod"], autopct='%1.1f%%', startangle=90)
plt.title('Payment Method Distribution')
plt.axis('equal') # Equal aspect ratio ensures that pie is drawn as a circle.
plt.savefig('payment_method_distribution.png')
plt.close() # Close the plot to free up memory

# 3.7. Average Product Ratings
product_ratings = reviews_df.groupby("ProductID")["Rating"].mean().reset_index()
# Merge with products_df to get ProductNames
product_ratings_details = pd.merge(product_ratings, products_df, on="ProductID", how="left")
print("\nAverage Product Ratings (Top 10):")
print(product_ratings_details.sort_values(by="Rating", ascending=False).head(10)[["ProductName", "Rating"]])

plt.figure(figsize=(12, 6))
sns.barplot(x="ProductName", y="Rating", data=product_ratings_details.sort_values(by="Rating", ascending=False).head(10))
plt.title('Top 10 Products by Average Rating')
plt.xlabel('Product Name')
plt.ylabel('Average Rating')
plt.xticks(rotation=45, ha='right')
plt.tight_layout()
plt.savefig('average_product_ratings.png')
plt.close() # Close the plot to free up memory


