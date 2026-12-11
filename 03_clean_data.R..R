# =====================================
# Task 4 - Data Cleaning
# FIFA World Cup 2022
# Matches Data
# =====================================

library(jsonlite)
library(dplyr)
library(purrr)
library(readr)

# Project paths
raw_dir <- file.path(project_dir, "data", "raw")
processed_dir <- file.path(project_dir, "data", "processed")

# Find matches files
matches_files <- list.files(
  file.path(raw_dir, "matches"),
  pattern = "\\.json$",
  recursive = TRUE,
  full.names = TRUE
)

# Load matches data
matches_list <- map(
  matches_files,
  ~ fromJSON(.x, flatten = TRUE)
)

# Combine all matches
matches <- bind_rows(matches_list)

# Display original information
cat("Original rows:", nrow(matches), "\n")

# Remove exact duplicate records
matches_clean <- distinct(matches)

# Remove records without match_id
matches_clean <- matches_clean %>%
  filter(!is.na(match_id))

# Convert match_date to Date
matches_clean <- matches_clean %>%
  mutate(match_date = as.Date(match_date))

# Save cleaned data
write_csv(
  matches_clean,
  file.path(processed_dir, "matches_clean.csv")
)

# Final report
cat("Cleaned rows:", nrow(matches_clean), "\n")
cat("Duplicates removed:", nrow(matches) - nrow(matches_clean), "\n")
cat("Matches cleaning completed successfully!\n")
# =====================================
# Task 4 - Data Cleaning
# FIFA World Cup 2022
# Events Data
# =====================================

# Get all events files
event_files <- list.files(
  file.path(raw_dir, "events"),
  pattern = "\\.json$",
  recursive = TRUE,
  full.names = TRUE
)

cat("Events files found:", length(event_files), "\n")

# Stop if no files found
if (length(event_files) == 0) {
  stop("No events files found!")
}

# Read and combine all events
events_list <- map2(
  event_files,
  seq_along(event_files),
  function(path, i) {
    
    data <- fromJSON(path, flatten = TRUE)
    
    # Extract match ID from filename
    data$match_id <- tools::file_path_sans_ext(
      basename(path)
    )
    
    data
  }
)

events <- bind_rows(events_list)

# Original information
cat("Original events:", nrow(events), "\n")

# Remove records without event ID
events_clean <- events %>%
  filter(!is.na(id), id != "")

# Remove duplicate event IDs
events_clean <- events_clean %>%
  distinct(id, .keep_all = TRUE)

# Convert numeric columns
events_clean <- events_clean %>%
  mutate(
    minute = as.integer(minute),
    second = as.integer(second)
  )

# Convert list columns to JSON text
list_cols <- names(events_clean)[
  vapply(events_clean, is.list, logical(1))
]

events_clean <- events_clean %>%
  mutate(
    across(
      all_of(list_cols),
      ~ map_chr(.x, function(value) {
        if (is.null(value) || length(value) == 0) {
          NA_character_
        } else {
          as.character(toJSON(
            value,
            auto_unbox = TRUE,
            null = "null"
          ))
        }
      })
    )
  )

# Save cleaned events
write_csv(
  events_clean,
  file.path(processed_dir, "events_clean.csv")
)

# Final report
cat("Cleaned events:", nrow(events_clean), "\n")

cat(
  "Events removed:",
  nrow(events) - nrow(events_clean),
  "\n"
)

cat("Events cleaning completed successfully!\n")