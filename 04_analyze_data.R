# =====================================
# Task 4 - Load Cleaned Data
# FIFA World Cup 2022
# =====================================

# Load packages
library(dplyr)
library(ggplot2)
library(readr)

# Project directory
project_dir <- "C:/Users/USER/OneDrive - Horus University In Egypt/Documents/Football_DNA"

# Processed data directory
processed_dir <- file.path(project_dir, "data", "processed")

# Load matches
matches <- read_csv(
  file.path(processed_dir, "matches_clean.csv")
)

# Load events
events <- read_csv(
  file.path(processed_dir, "events_clean.csv")
)

# Check data
cat("Matches loaded:", nrow(matches), "\n")
cat("Events loaded:", nrow(events), "\n")

# Display first rows
head(matches)
head(events)

# Display structure
str(matches)
str(events)

cat("\nData loaded successfully!\n")
# Check matches data
class(matches)
names(matches)
length(matches)

# Check events data
class(events)
names(events)
length(events)

# Display data structure
str(matches, max.level = 2)
str(events, max.level = 2)

# Task 3 - Inspect nested columns

cat("MATCHES nested columns:\n")

matches_nested <- names(matches)[
  sapply(matches, is.list)
]

print(matches_nested)


cat("\nEVENTS nested columns:\n")

events_nested <- names(events)[
  sapply(events, is.list)
]

print(events_nested)


# Check dimensions
cat("\nMatches dimensions:\n")
print(dim(matches))

cat("\nEvents dimensions:\n")
print(dim(events))

# Task 4 - Data Cleaning

# 1. Check missing values

cat("Missing values in MATCHES:\n")
print(colSums(is.na(matches)))

cat("\nMissing values in EVENTS:\n")
print(colSums(is.na(events)))


# 2. Check duplicate records

cat("\nDuplicate rows in MATCHES:\n")
print(sum(duplicated(matches)))

cat("\nDuplicate rows in EVENTS:\n")
print(sum(duplicated(events)))


# 3. Check data types

cat("\nMATCHES data types:\n")
print(sapply(matches, class))

cat("\nEVENTS data types:\n")
print(sapply(events, class))

cat("MATCHES Missing:", sum(is.na(matches)), "\n")
cat("MATCHES Duplicates:", sum(duplicated(matches)), "\n")

cat("EVENTS Missing:", sum(is.na(events)), "\n")
cat("EVENTS Duplicates:", sum(duplicated(events)), "\n")

# Missing Values Analysis

matches_missing <- sort(
  colSums(is.na(matches)),
  decreasing = TRUE
)

events_missing <- sort(
  colSums(is.na(events)),
  decreasing = TRUE
)

cat("MATCHES - Top Missing Columns:\n")
print(head(matches_missing[matches_missing > 0], 15))

cat("\nEVENTS - Top Missing Columns:\n")
print(head(events_missing[events_missing > 0], 15))

cat("MATCHES Missing Values by Column:\n")

print(matches_missing[matches_missing > 0])

cat("\nEVENTS Missing Values by Column:\n")

print(events_missing[events_missing > 0])


