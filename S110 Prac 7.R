library(dplyr)  # For select()

# Load your dataset
housing <- read.csv("computer_prices.csv")

cat("--- Original Dataset (First 3 rows) ---\n")
print(head(housing, 3))


# -------------------------------
# 1. SELECTING VARIABLES (Keep columns)
# -------------------------------

# Example A: Select specific columns by name
selected_cols <- housing %>%
  select(device_type, brand, model, release_year)

cat("--- Selected Specific Columns ---\n")
print(head(selected_cols, 3))

# Example B: Select a range of columns  
# Select columns from device_type to form_factor (based on dataset column order)
range_cols <- housing %>%
  select(device_type:form_factor)

cat("--- Selected Range of Columns (device_type to form_factor) ---\n")
print(head(range_cols, 3))

# Example C: Select columns starting with "cpu"
starts_with_cpu <- housing %>%
  select(starts_with("cpu"))

cat("--- Selected columns starting with 'cpu' ---\n")
print(head(starts_with_cpu, 3))


# -------------------------------
# 2. DROPPING VARIABLES (Remove columns)
# -------------------------------

# Example A: Drop a single specific column  
# Drop 'gpu_brand'
dropped_one <- housing %>%
  select(-gpu_brand)

cat("--- Dataset with 'gpu_brand' dropped ---\n")
print(names(dropped_one))

# Example B: Drop multiple columns  
# Drop 'gpu_brand' and 'gpu_model'
dropped_multiple <- housing %>%
  select(-gpu_brand, -gpu_model)

cat("--- Dataset with 'gpu_brand' and 'gpu_model' dropped ---\n")
print(names(dropped_multiple))

# Example C: Drop a range of columns  
# Drop all columns from release_year to os
dropped_range <- housing %>%
  select(-(release_year:os))

cat("--- Dataset with columns 'release_year' to 'os' dropped ---\n")
print(names(dropped_range))

