library(dplyr)

# Load our spotless processed data
harvest <- read.csv("data/processed/cobra_harvest_clean.csv", stringsAsFactors = TRUE)

# 1. Sum yields per plot so intercropped plots represent TOTAL plot yield
plot_totals <- harvest %>%
  group_by(plot_id, plot_nr, block, treatment_id, treatment_crops, cropping_system) %>%
  summarise(
    total_grain_yield   = sum(grain_yield),
    total_residue_yield = sum(residue_yield),
    mean_residue_n      = mean(residue_n),
    .groups = "drop"
  )

# 2. Summary statistics by treatment (mean and SD across the 4 blocks)
treatment_summary <- plot_totals %>%
  group_by(treatment_id, treatment_crops, cropping_system) %>%
  summarise(
    n_plots       = n(),
    mean_grain    = mean(total_grain_yield),
    sd_grain      = sd(total_grain_yield),
    mean_residue  = mean(total_residue_yield),
    mean_res_n    = mean(mean_residue_n),
    .groups = "drop"
  )

print(treatment_summary)

# 3. RCBD ANOVA: Does treatment significantly affect total grain yield?
anova_model <- aov(total_grain_yield ~ treatment_id + block, data = plot_totals)
summary(anova_model)

# Save summary table to output/
write.csv(treatment_summary, "output/treatment_summary.csv", row.names = FALSE)
write.csv(plot_totals, "data/processed/cobra_plot_totals.csv", row.names = FALSE)
library(dplyr)

harvest <- read.csv("data/processed/cobra_harvest_clean.csv", stringsAsFactors = TRUE) %>%
  mutate(block = as.factor(block))

plot_totals <- harvest %>%
  group_by(plot_id, plot_nr, block, treatment_id, treatment_crops, cropping_system) %>%
  summarise(
    total_grain_yield   = sum(grain_yield),
    total_residue_yield = sum(residue_yield),
    mean_residue_n      = mean(residue_n),
    .groups = "drop"
  )

treatment_summary <- plot_totals %>%
  group_by(treatment_id, treatment_crops, cropping_system) %>%
  summarise(
    n_plots       = n(),
    mean_grain    = mean(total_grain_yield),
    sd_grain      = sd(total_grain_yield),
    mean_residue  = mean(total_residue_yield),
    mean_res_n    = mean(mean_residue_n),
    .groups = "drop"
  )

# Print all columns without hiding anything
print(as.data.frame(treatment_summary))

# Correct RCBD ANOVA (block should now have Df = 3!)
anova_model <- aov(total_grain_yield ~ treatment_id + block, data = plot_totals)
summary(anova_model)

# Tukey post-hoc test: WHICH specific treatments differ from each other?
TukeyHSD(anova_model, "treatment_id")

# Save updated summary tables
write.csv(treatment_summary, "output/treatment_summary.csv", row.names = FALSE)
write.csv(plot_totals, "data/processed/cobra_plot_totals.csv", row.names = FALSE)