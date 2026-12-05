# 04_regression.R
# Econometric modeling and diagnostic checks

library(tidyverse)
library(car)
library(lmtest)
library(sandwich)
library(stargazer)

# 1. Load cleaned dataset
df <- read_csv("data/processed/nigeria_sme_clean.csv")

# 2. Estimate Baseline OLS Model
ols_model <- lm(smep ~ af + ir + col + fl + fs + firm_age, data = df)
summary(ols_model)

# 3. Diagnostic Checks
print("Variance Inflation Factors (VIF):")
print(vif(ols_model))

print(bptest(ols_model))
robust_se <- sqrt(diag(vcovHC(ols_model, type = "HC1")))

# 4. Export Regression Results Table
stargazer(ols_model, ols_model,
          se = list(NULL, robust_se),
          column.labels = c("Standard OLS", "Robust SE"),
          type = "html",
          title = "Regression Results: Determinants of Nigerian SME Performance",
          dep.var.labels = "SME Performance (SMEP)",
          out = "outputs/tables/regression_results.html")

# Optional: Logistic Regression if dependent variable is binary (e.g., Loan Access)
# logit_model <- glm(af ~ ir + col + fl + fs + firm_age, data = df, family = binomial(link = "logit"))
# summary(logit_model)
# stargazer(logit_model, type = "html", out = "outputs/tables/logit_results.html")

print("Step 04 Complete: Regression models and diagnostics exported.")
