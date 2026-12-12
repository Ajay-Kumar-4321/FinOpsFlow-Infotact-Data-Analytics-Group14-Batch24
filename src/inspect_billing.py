from pathlib import Path
import pandas as pd

Root =Path(__file__).resolve().parents[1]
file_path = Root/"data"/"raw"/"aws_cur.csv"

df=pd.read_csv(file_path)

print("\n---AWS BILLING DATA---")
print(df)

print("\n---COLUMN NAMES---")
print(df.columns.tolist())

print("\n---DATA TYPES---")
print(df.dtypes)

# Check missing values
print("\n--- MISSING VALUES ---")
print(df.isnull().sum())

# Check duplicate rows
print("\n--- DUPLICATE ROWS ---")
print(df.duplicated().sum())

# Display dataset shape
print("\n--- DATASET SHAPE ---")
print(df.shape)

# Display all column names
print("\n--- ALL COLUMN NAMES ---")
for column in df.columns:
    print(column)

# Display numerical data summary
print("\n--- NUMERICAL DATA SUMMARY ---")
print(df.describe())

# Calculate missing values percentage
print("\n--- MISSING VALUES PERCENTAGE ---")
missing_percentage = df.isnull().mean() * 100
print(missing_percentage)

# Calculate duplicate records
duplicate_count = df.duplicated().sum()

print("\n--- DUPLICATE RECORD COUNT ---")
print(duplicate_count)

# Remove duplicate rows
df_cleaned = df.drop_duplicates()

print("\n--- CLEANED DATASET SHAPE ---")
print(df_cleaned.shape)

# Check missing values in cleaned dataset
print("\n--- MISSING VALUES AFTER DUPLICATE REMOVAL ---")
print(df_cleaned.isnull().sum())

# Check missing values in cleaned dataset
print("\n--- MISSING VALUES AFTER DUPLICATE REMOVAL ---")
print(df_cleaned.isnull().sum())

# Save cleaned dataset
OUTPUT_PATH = Path("D:/FinOpsFlow_Output/aws_cur_cleaned.csv")

OUTPUT_PATH.parent.mkdir(parents=True, exist_ok=True)

df_cleaned.to_csv(OUTPUT_PATH, index=False)

print("\n--- DATA SAVED SUCCESSFULLY ---")
print(OUTPUT_PATH)

# Verify cleaned CSV file
print("\n--- VERIFY CLEANED FILE ---")
print("File exists:", OUTPUT_PATH.exists())
print("File size (MB):", round(OUTPUT_PATH.stat().st_size / (1024 * 1024), 2))

# Display cleaned dataset row count
print("\n--- CLEANED DATASET ROW COUNT ---")
print("Rows:", len(df_cleaned))
print("Columns:", len(df_cleaned.columns))

# Count rows containing missing values
missing_rows = df_cleaned.isnull().any(axis=1).sum()

print("\n--- ROWS WITH MISSING VALUES ---")
print("Missing rows:", missing_rows)

# Display cleaned data preview
print("\n--- CLEANED DATA PREVIEW ---")
print(df_cleaned.head())
