# =====================================
# Football DNA - Data Collection
# FIFA World Cup 2022
# =====================================

# Project folder
project_dir <- "C:/Users/USER/OneDrive - Horus University In Egypt/Documents/Football_DNA"

# Create folders
dir.create(file.path(project_dir, "data/raw/matches"),
           recursive = TRUE, showWarnings = FALSE)

dir.create(file.path(project_dir, "data/raw/events"),
           recursive = TRUE, showWarnings = FALSE)

dir.create(file.path(project_dir, "data/raw/lineups"),
           recursive = TRUE, showWarnings = FALSE)

# StatsBomb source
base_url <- "https://raw.githubusercontent.com/statsbomb/open-data/master/data"

# Download competitions
download.file(
  paste0(base_url, "/competitions.json"),
  file.path(project_dir, "data/raw/competitions.json"),
  mode = "wb"
)

# Download World Cup 2022 matches
matches_url <- paste0(base_url, "/matches/43/106.json")

matches_file <- file.path(
  project_dir, "data/raw/matches/106.json"
)

download.file(matches_url, matches_file, mode = "wb")

# Read matches
matches <- jsonlite::fromJSON(
  matches_file,
  simplifyVector = FALSE
)

# Extract match IDs
match_ids <- vapply(
  matches,
  function(x) as.character(x$match_id),
  character(1)
)

# Download events and lineups
for (id in match_ids) {
  
  download.file(
    paste0(base_url, "/events/", id, ".json"),
    file.path(project_dir, "data/raw/events",
              paste0(id, ".json")),
    mode = "wb",
    quiet = TRUE
  )
  
  download.file(
    paste0(base_url, "/lineups/", id, ".json"),
    file.path(project_dir, "data/raw/lineups",
              paste0(id, ".json")),
    mode = "wb",
    quiet = TRUE
  )
  
  cat("Downloaded match:", id, "\n")
}

cat("\nDATA DOWNLOAD COMPLETED!\n")
cat("Total matches:", length(match_ids), "\n")