# 05_extensions.R
# Extensions: Moderation (Interactions), Non-linearity, and Firm-Age Heterogeneity

library(tidyverse)
library(lmtest)
library(sandwich)
library(stargazer)

# 1. Load cleaned dataset
df <- read_csv("data/processed/nigeria_sme_clean.csv", show_col_types = FALSE) %>%
  mutate(
    col = as.factor(col),
    fl_group = ifelse(fl >= median(fl, na.rm = TRUE), "High Financial Literacy", "Low Financial Literacy"),
    age_cohort = ifelse(firm_age <= median(firm_age, na.rm = TRUE), "Young SMEs", "Mature SMEs")
  )

# 2. Extension Models
# Model 1: Baseline OLS (from Script 04)
m_base <- lm(smep ~ af + ir + col + fl + fs + firm_age, data = df)

# Model 2: Moderation (Does Financial Literacy buffer high Interest Rates? Does Collateral boost Access?)
m_interact <- lm(smep ~ af * col + ir * fl + fs + firm_age, data = df)

# Model 3: Non-linear Firm Age (Diminishing returns check)
m_nonlin <- lm(smep ~ af + ir + col + fl + fs + firm_age + I(firm_age^2), data = df)

# Model 4 & 5: Sub-sample Heterogeneity (Young vs. Mature SMEs)
m_young <- lm(smep ~ af + ir + col + fl + fs + firm_age, data = filter(df, age_cohort == "Young SMEs"))
m_mature <- lm(smep ~ af + ir + col + fl + fs + firm_age, data = filter(df, age_cohort == "Mature SMEs"))

# Compute Heteroskedasticity-Consistent (HC1) Robust Standard Errors
se_base     <- sqrt(diag(vcovHC(m_base, type = "HC1")))
se_interact <- sqrt(diag(vcovHC(m_interact, type = "HC1")))
se_nonlin   <- sqrt(diag(vcovHC(m_nonlin, type = "HC1")))
se_young    <- sqrt(diag(vcovHC(m_young, type = "HC1")))
se_mature   <- sqrt(diag(vcovHC(m_mature, type = "HC1")))

# 3. Export Extension Regression Table
stargazer(
  m_base, m_interact, m_nonlin, m_young, m_mature,
  se = list(se_base, se_interact, se_nonlin, se_young, se_mature),
  type = "html",
  title = "Extension Results: Moderation, Non-Linearity, and Age Heterogeneity (Robust SE)",
  column.labels = c("Baseline", "Interactions", "Quadratic Age", "Young SMEs", "Mature SMEs"),
  dep.var.labels = "SME Performance (SMEP)",
  out = "outputs/tables/extension_results.html"
)

# 4. Export Interaction Visualization (Interest Rate x Financial Literacy)
p_interact <- ggplot(df, aes(x = ir, y = smep, color = fl_group)) +
  geom_point(alpha = 0.45) +
  geom_smooth(method = "lm", se = TRUE, linewidth = 1.1) +
  labs(
    title = "Moderation Effect: Interest Rate Burden by Financial Literacy",
    subtitle = "OLS linear fit with 95% confidence bands",
    x = "Interest Rate (%)",
    y = "SME Performance (SMEP)",
    color = "Financial Literacy Level"
  ) +
  theme_minimal(base_size = 12) +
  theme(legend.position = "bottom")

ggsave("outputs/figures/interaction_ir_fl.png", plot = p_interact, width = 8, height = 5.5, dpi = 300)

print("Step 05 Complete: Extension models and interaction plot exported.")
