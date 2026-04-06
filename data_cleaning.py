import pandas as pd

# Load raw data
df = pd.read_excel("BlinkIT Grocery Data.xlsx")

print("Shape:", df.shape)
print(df.head())
print(df.dtypes)
print(df.isnull().sum())

# Standardize product categories (12 categories)
print("\nUnique categories before:", df['Item Type'].nunique())
df['Item Type'] = df['Item Type'].str.strip().str.title()
print("Unique categories after:", df['Item Type'].nunique())

# Remove duplicates
df.drop_duplicates(inplace=True)

# Fill or drop nulls
df['Item Weight'].fillna(df['Item Weight'].mean(), inplace=True)
df.dropna(subset=['Outlet_Identifier', 'Item_Identifier'], inplace=True)

# Standardize fat content column (common dirty data issue in this dataset)
df['Item Fat Content'] = df['Item Fat Content'].replace({
    'LF': 'Low Fat', 'low fat': 'Low Fat',
    'reg': 'Regular'
})

# Save cleaned data
df.to_csv("BlinkIT_Cleaned.csv", index=False)
print("\nCleaned data saved. Final shape:", df.shape)
