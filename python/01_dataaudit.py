import pandas as pd

# ============================================
# 1. LOAD RAW DATA
# ============================================

df = pd.read_csv("data/raw/superstore.csv")

print("Original shape:", df.shape)


# ============================================
# 2. CONVERT DATE COLUMNS
# ============================================

df["Order Date"] = pd.to_datetime(
    df["Order Date"],
    dayfirst=True
)

df["Ship Date"] = pd.to_datetime(
    df["Ship Date"],
    dayfirst=True
)


# ============================================
# 3. CREATE SHIPPING DURATION
# ============================================

df["Shipping Days"] = (
    df["Ship Date"] - df["Order Date"]
).dt.days


# ============================================
# 4. CREATE TIME DIMENSIONS
# ============================================

df["Order Year"] = df["Order Date"].dt.year

df["Order Month"] = df["Order Date"].dt.month

df["Order Month Name"] = df["Order Date"].dt.month_name()

df["Order Quarter"] = (
    "Q" + df["Order Date"].dt.quarter.astype(str)
)

df["Order Weekday"] = df["Order Date"].dt.day_name()


# ============================================
# 5. DATA QUALITY CHECKS
# ============================================

print("\n===== DATA TYPES AFTER CLEANING =====")
print(df.dtypes)

print("\n===== MISSING VALUES =====")
print(df.isnull().sum())

print("\n===== DUPLICATE ROWS =====")
print(df.duplicated().sum())

print("\n===== SHIPPING DAYS =====")
print(df["Shipping Days"].describe())

print("\n===== INVALID SHIPPING DAYS =====")
print(
    df[df["Shipping Days"] < 0]
)


# ============================================
# 6. SAVE CLEANED DATASET
# ============================================

df.to_csv(
    "data/processed/superstore_clean.csv",
    index=False
)

print("\n===== CLEANING COMPLETE =====")
print("Cleaned shape:", df.shape)
print("Cleaned dataset saved to:")
print("data/processed/superstore_clean.csv")