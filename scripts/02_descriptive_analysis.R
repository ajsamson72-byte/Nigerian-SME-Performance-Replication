# 02_descriptive_analysis.R
# Descriptive statistics and exploratory visualizations

library(tidyverse)
library(stargazer)

# 1. Load cleaned dataset
df <- read_csv("data/processed/nigeria_sme_clean.csv")

# 2. Summary statistics table
summary_vars <- df %>%
  select(smep, af, ir, fl, fs, firm_age) %>%
  as.data.frame()

stargazer(summary_vars,
          type = "html",
          title = "Descriptive Statistics of Sampled Nigerian SMEs",
          digits = 2,
          out = "outputs/tables/descriptive_stats.html")

# 3. Frequency table for Collateral
col_freq <- df %>%
  count(col) %>%
  mutate(percentage = round(n / sum(n) * 100, 1))

write_csv(col_freq, "outputs/tables/collateral_frequency.csv")

# 4. Visualization: SME Performance by Access to Finance
p1 <- ggplot(df, aes(x = factor(af), y = smep, fill = factor(af))) +
  geom_boxplot(alpha = 0.7) +
  labs(
    title = "SME Performance by Access to External Finance",
    x = "Access to Finance (0 = No, 1 = Yes)",
    y = "SME Performance (SMEP)",
    fill = "Access Status"
  ) +
  theme_minimal()

ggsave("outputs/figures/smep_by_access.png", plot = p1, width = 7, height = 5, dpi = 300)
print("Step 02 Complete: Descriptive tables and figures exported to outputs/")
