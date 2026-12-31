# Run install.packages("ggplot2") once in the Console if you don't have it yet
library(ggplot2)
library(dplyr)

# Load both processed tables
plot_totals <- read.csv("data/processed/cobra_plot_totals.csv", stringsAsFactors = TRUE) %>%
  mutate(block = as.factor(block))

harvest_clean <- read.csv("data/processed/cobra_harvest_clean.csv", stringsAsFactors = TRUE)

# Create readable labels for treatments on the x-axis
label_map <- c(
  "COBRA_DIVE_11" = "Peas\n(mono)",
  "COBRA_DIVE_7"  = "Peas\n(mono control)",
  "COBRA_DIVE_12" = "Peas +\nSpring Barley",
  "COBRA_DIVE_3"  = "Faba Beans\n(mono)",
  "COBRA_DIVE_4"  = "Faba Beans +\nSpring Wheat"
)

plot_totals <- plot_totals %>%
  mutate(label = factor(label_map[as.character(treatment_id)],
                        levels = c("Peas\n(mono control)", "Peas\n(mono)",
                                   "Peas +\nSpring Barley", "Faba Beans\n(mono)",
                                   "Faba Beans +\nSpring Wheat")))

# --- Plot 1: Total plot grain yield by treatment (mean ± SD + raw plot points) ---
p1 <- ggplot(plot_totals, aes(x = label, y = total_grain_yield, color = cropping_system)) +
  geom_jitter(width = 0.12, size = 2.5, alpha = 0.65) +
  stat_summary(fun = mean, geom = "point", size = 4, shape = 18, color = "black") +
  stat_summary(fun.data = mean_sdl, fun.args = list(mult = 1),
               geom = "errorbar", width = 0.18, linewidth = 0.7, color = "black") +
  scale_color_manual(values = c("intercropping" = "#2E7D32", "monocropping" = "#1565C0"),
                     name = "System") +
  labs(
    title = "Total Plot Grain Yield by Treatment (COBRA Dive, 2014)",
    subtitle = "Individual plots (points) with treatment mean ± 1 SD (black diamonds/bars); RCBD n = 4 blocks",
    x = NULL,
    y = "Total Grain Yield (t/ha)"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    legend.position = "top",
    plot.title = element_text(face = "bold"),
    panel.grid.minor = element_blank()
  )

ggsave("output/plots/01_total_grain_yield_by_treatment.png", p1, width = 8, height = 5, dpi = 300)

# --- Plot 2: Mean grain yield broken down by crop species ---
species_means <- harvest_clean %>%
  group_by(treatment_id, crop_species) %>%
  summarise(mean_yield = mean(grain_yield), .groups = "drop") %>%
  mutate(label = factor(label_map[as.character(treatment_id)],
                        levels = c("Peas\n(mono control)", "Peas\n(mono)",
                                   "Peas +\nSpring Barley", "Faba Beans\n(mono)",
                                   "Faba Beans +\nSpring Wheat")))

p2 <- ggplot(species_means, aes(x = label, y = mean_yield, fill = crop_species)) +
  geom_col(width = 0.65, color = "white") +
  scale_fill_brewer(palette = "Set2", name = "Harvested Species") +
  labs(
    title = "Species Contribution to Mean Grain Yield",
    subtitle = "Stacked bars show how intercropped plots partition total yield across partner crops",
    x = NULL,
    y = "Mean Grain Yield (t/ha)"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    legend.position = "top",
    plot.title = element_text(face = "bold"),
    panel.grid.minor = element_blank()
  )

ggsave("output/plots/02_yield_contribution_by_species.png", p2, width = 8, height = 5, dpi = 300)

print(p1)
print(p2)