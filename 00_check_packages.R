# Check R version
R.version.string

# Check required packages
packages <- c(
  "jsonlite",
  "dplyr",
  "tidyr",
  "purrr",
  "readr",
  "ggplot2"
)

installed <- packages %in% rownames(installed.packages())

data.frame(
  Package = packages,
  Installed = installed
)

