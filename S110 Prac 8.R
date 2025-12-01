# Load libraries
library(dplyr)
library(tidyr)

# 1. IMPORT DATASET  
df <- read.csv("final_data.csv", na.strings = c("", "NA"))

cat("----- ORIGINAL DATA (FIRST 6 ROWS) -----\n")
head(df)

# Count missing values in each column
cat("----- MISSING VALUE COUNT PER COLUMN -----\n")
colSums(is.na(df))

# 2. OPTION A: REMOVE ROWS WITH ANY MISSING VALUES
df_removeNA <- na.omit(df)

cat("Rows before:", nrow(df), "\n")
cat("Rows after removing NA:", nrow(df_removeNA), "\n")

# 3. OPTION B: REPLACE MISSING VALUES WITH SIMPLE DEFAULTS
# Only replace numeric columns with mean & character columns with "Unknown"

df_clean <- df %>%
  mutate(
    across(where(is.numeric), ~ ifelse(is.na(.), mean(., na.rm = TRUE), .)),
    across(where(is.character), ~ ifelse(is.na(.), "Unknown", .))
  )

cat("----- CLEANED DATA (FIRST 6 ROWS) -----\n")
head(df_clean)

# Check remaining missing values
cat("----- REMAINING MISSING VALUES -----\n")
colSums(is.na(df_clean))
