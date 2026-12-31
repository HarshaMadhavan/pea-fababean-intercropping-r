# Load required packages
library(DBI)
library(RSQLite)
library(dplyr)

# Connect read-only to the raw SQLite database
db_path <- "data/raw/IBLA_COBRA_P_zenodo_2025_04_27.sqlite"
con <- dbConnect(RSQLite::SQLite(), dbname = db_path, flags = RSQLite::SQLITE_RO)

# Read the harvest view and immediately disconnect
harvest_raw <- dbReadTable(con, "harvest_view")
dbDisconnect(con)

# Select only the useful columns, rename them cleanly, and fix data types
harvest_clean <- harvest_raw %>%
  select(
    plot_id         = pk_spatial_design_id,
    plot_nr         = plot_nr,
    block           = block,
    treatment_id    = fk_treatment_id,
    treatment_crops = factor_1_description,
    cropping_system = factor_2_description,
    crop_species    = crop_species,
    harvest_date    = date_harvest,
    grain_yield     = yield_biomass,
    grain_moisture  = residue_moisture,
    residue_yield   = residue_biomass,
    residue_n       = nitrogen_content_residue_biomass
  ) %>%
  mutate(
    block           = as.factor(block),
    treatment_id    = as.factor(treatment_id),
    cropping_system = as.factor(cropping_system),
    crop_species    = as.factor(crop_species),
    harvest_date    = as.Date(harvest_date)
  )

# Inspect the clean table and check for missing values
str(harvest_clean)
colSums(is.na(harvest_clean))

# Save the clean dataset into data/processed/
write.csv(harvest_clean, "data/processed/cobra_harvest_clean.csv", row.names = FALSE)