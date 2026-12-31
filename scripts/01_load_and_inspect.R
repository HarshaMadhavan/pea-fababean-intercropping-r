# Install packages only if you don't have them yet
# (remove the # and run once if R says "there is no package called...")
# install.packages(c("DBI", "RSQLite"))

library(DBI)
library(RSQLite)

# Connect to the raw SQLite database (read-only so we can't accidentally edit it)
db_path <- "data/raw/IBLA_COBRA_P_zenodo_2025_04_27.sqlite"
con <- dbConnect(RSQLite::SQLite(), dbname = db_path, flags = RSQLite::SQLITE_RO)

# List all tables ("boxes") inside the database
tables <- dbListTables(con)
print(tables)
# Check how many rows are in each key table/view
key_tables <- c(
  "study_tbl",
  "site_tbl",
  "treatment_tbl",
  "spatial_design_tbl",
  "harvest_tbl",
  "harvest_view",
  "harvest_variety_view",
  "variety_specification_tbl"
)

for (tbl in key_tables) {
  n_rows <- dbGetQuery(con, paste0("SELECT COUNT(*) AS n FROM ", tbl))$n
  cat(tbl, ":", n_rows, "rows\n")
}
# Pull the harvest view and treatment table into R dataframes
harvest <- dbReadTable(con, "harvest_view")
treatments <- dbReadTable(con, "treatment_tbl")

# Check the column names and structure of harvest
str(harvest)

# Always check the treatments table
print(treatments)
# Always close the database connection cleanly when finished
dbDisconnect(con)