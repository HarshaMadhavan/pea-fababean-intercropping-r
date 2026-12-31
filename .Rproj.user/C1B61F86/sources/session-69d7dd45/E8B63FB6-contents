# Pea & Faba Bean Intercropping Trial Analysis (R)

Data extraction, cleaning, quality control, and Randomized Complete Block Design (RCBD) statistical analysis of a 2014 organic field trial comparing monocropping and cereal–legume intercropping systems in Luxembourg (**COBRA Dive**, IBLA).

## Key Results

* **Pea + spring barley intercropping** (`COBRA_DIVE_12`) significantly outyielded **faba bean + spring wheat intercropping** (`COBRA_DIVE_4`) in total plot grain yield (Tukey HSD *p* adj = 0.0029).
* **Reference pea monocrop** (`COBRA_DIVE_7`) also significantly outyielded **faba bean + spring wheat** (*p* adj = 0.0024).
* Pea + spring barley intercropping was statistically indistinguishable from the top pea monocrop control (*p* adj = 0.9999), demonstrating comparable total grain yield with added crop diversity.

### Visualizations

![Total Plot Grain Yield by Treatment](output/plots/01_total_grain_yield_by_treatment.png)

![Species Contribution to Mean Grain Yield](output/plots/02_yield_contribution_by_species.png)

## Data Source

* **Database:** `IBLA_COBRA_P_zenodo_2025_04_27.sqlite` (relational SQLite database, 43 tables/views) — Zenodo DOI: [`10.5281/zenodo.15276083`](https://doi.org/10.5281/zenodo.15276083)
* **Metadata Dictionary:** `OYUP_database_Metadata.xlsx`
* **Experimental Design:** RCBD with 5 treatments × 4 blocks (20 plots; 28 harvest rows due to separate species harvests in intercropped plots).

## Project Structure

```text
pea-fababean-intercropping-r/
├── data/
│   ├── raw/                  # Untouched SQLite database & OYUP metadata dictionary
│   └── processed/            # Cleaned harvest table & plot-level totals (CSV)
├── scripts/
│   ├── 01_load_and_inspect.R # Read-only SQLite connection, table audit & row counts
│   ├── 02_clean_data.R       # Column selection, type fixing & NA check
│   ├── 03_analysis.R         # Plot-level aggregation, RCBD ANOVA & Tukey HSD
│   └── 04_plots.R            # ggplot2 publication-ready figures
├── output/
│   ├── treatment_summary.csv # Summary statistics by treatment
│   └── plots/                # Saved PNG figures (300 dpi)
└── README.md