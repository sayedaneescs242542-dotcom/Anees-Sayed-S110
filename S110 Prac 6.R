library(dplyr)

# 1. SETUP: Create Two Simple Datasets

# Dataset 1: Sales in January
data_jan <- data.frame(
  ID = c(1, 2, 3),
  Name = c("Amit", "Piyush", "Rahul"),
  Jan_Sales = c(120, 180, 250)
)

# Dataset 2: Sales in February
data_feb <- data.frame(
  ID = c(1, 2, 3),
  Name = c("Amit", "Piyush", "Rahul"),
  Feb_Sales = c(140, 200, 270)
)

# Dataset 3: New Employees (For appending example)
data_new_hires <- data.frame(
  ID = c(4, 5),
  Name = c("Sneha", "Rohan"),
  Jan_Sales = c(90, 110)
)

print("--- Data January ---")
print(data_jan)
print("--- Data February ---")
print(data_feb)

# 2. MERGE (Joining Columns)
merged_data <- merge(data_jan, data_feb, by = c("ID", "Name"))

print("--- Merged Data (Columns Added) ---")
print(merged_data)


# 3. APPEND (Stacking Rows)
final_list <- bind_rows(data_jan, data_new_hires)

print("--- Appended Data (Rows Added) ---")
print(final_list)
