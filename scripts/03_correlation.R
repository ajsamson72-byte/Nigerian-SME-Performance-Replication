# 03_correlation.R
# Correlation matrix and multicollinearity screening

library(tidyverse)
library(corrplot)

# 1. Load cleaned dataset
df <- read_csv("data/processed/nigeria_sme_clean.csv")

# 2. Select numeric variables
num_vars <- df %>%
  select(smep, af, ir, fl, fs, firm_age)

# 3. Compute Pearson correlation matrix
cor_matrix <- cor(num_vars, use = "complete.obs")
print(round(cor_matrix, 3))
write.csv(round(cor_matrix, 3), "outputs/tables/correlation_matrix.csv")

# 4. Save correlation heatmap
png("outputs/figures/correlation_plot.png", width = 800, height = 800, res = 120)
corrplot(cor_matrix,
         method = "color",
         type = "upper",
         addCoef.col = "black",
         tl.col = "black",
         tl.srt = 45,
         title = "Correlation Matrix of Study Variables",
         mar = c(0, 0, 2, 0))
dev.off()

print("Step 03 Complete: Correlation matrix and heatmap saved.")
