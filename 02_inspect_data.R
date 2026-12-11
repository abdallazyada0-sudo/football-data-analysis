
# =====================================
# Task 3 - Data Inspection
# FIFA World Cup 2022
# =====================================

# Project directory
project_dir <- "C:/Users/USER/OneDrive - Horus University In Egypt/Documents/Football_DNA"

# Load packages
library(jsonlite)
library(dplyr)
library(purrr)

# =====================================
# 1. Load Matches
# =====================================

# Check possible file locations
matches_path <- file.path(
  project_dir, "data/raw/matches/106.json"
)

if (!file.exists(matches_path)) {
  matches_path <- file.path(
    project_dir, "data/raw/matches/43/106.json"
  )
}

if (!file.exists(matches_path)) {
  stop("Error: Matches file not found. Check your folder path.")
}

matches <- fromJSON(
  matches_path,
  simplifyVector = FALSE
)

# Number of matches
cat("Total Matches:", length(matches), "\n")


# =====================================
# 2. Extract Teams
# =====================================

teams <- unique(unlist(
  lapply(matches, function(x) {
    c(
      x$home_team$home_team_name,
      x$away_team$away_team_name
    )
  })
))

cat("Total Teams:", length(teams), "\n")

# Display teams
print(teams)


# =====================================
# 3. Load Events
# =====================================

events_folder <- file.path(
  project_dir, "data/raw/events"
)

event_files <- list.files(
  events_folder,
  pattern = "\\.json$",
  full.names = TRUE,
  recursive = TRUE
)

if (length(event_files) == 0) {
  stop("Error: No events JSON files found.")
}

sample_events <- fromJSON(
  event_files[1],
  simplifyVector = FALSE
)

cat(
  "Events in first match:",
  length(sample_events),
  "\n"
)


# =====================================
# 4. Display Event Types
# =====================================

event_types <- unique(
  sapply(sample_events, function(x) {
    
    if (is.null(x$type) || is.null(x$type$name)) {
      NA_character_
    } else {
      x$type$name
    }
    
  })
)

cat("\nEvent Types:\n")
print(event_types)


# =====================================
# 5. Display Match Structure
# =====================================

cat("\nMatch columns:\n")
print(names(matches[[1]]))


# =====================================
# 6. Finish
# =====================================

cat("\nInspection completed!\n")
