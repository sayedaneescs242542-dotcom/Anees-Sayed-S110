# TEXT MANIPULATION FOR YOUR NBA DATASET
# Using str_sub() and str_split()

# Install & load
library(stringr)
library(dplyr)
library(tidyr)

# 1. Import Dataset
df <- read.csv("final_data.csv")

cat("---- ORIGINAL DATA (FIRST 6 ROWS) ----\n")
head(df)

# 2. str_sub() Examples

# A. TEAM_NAME ke first 3 letters — short tag
df$TEAM_SHORT <- str_sub(df$TEAM_NAME, 1, 3)

# B. TEAM_NAME ka last 2 letters
df$TEAM_LAST2 <- str_sub(df$TEAM_NAME, -2, -1)

# C. TEAM_CITY ka first word ke first 4 letters
df$CITY_SHORT <- str_sub(df$TEAM_CITY, 1, 4)

cat("---- AFTER str_sub() ----\n")
head(df[, c("TEAM_NAME", "TEAM_SHORT", "TEAM_LAST2", "TEAM_CITY", "CITY_SHORT")])

# 3. str_split(): TEAM_NAME ko split karna
# Example: "Los Angeles" → "Los", "Angeles"

split_city <- str_split(df$TEAM_CITY, " ", simplify = TRUE)

# Agar city me 2 parts he (e.g., "Los Angeles")
df$CITY_PART1 <- split_city[, 1]
df$CITY_PART2 <- split_city[, 2]

cat("---- AFTER str_split() ----\n")
head(df[, c("TEAM_CITY", "CITY_PART1", "CITY_PART2")])

# 4. BONUS: separate() (tidyverse shortcut)
# TEAM_CITY ko do parts me break

df2 <- df %>%
  separate(TEAM_CITY, into = c("City_1", "City_2"), sep = " ", fill = "right")

cat("---- AFTER separate() ----\n")
head(df2[, c("City_1", "City_2")])
