# 01_import_clean.R
# Import, anonymize, clean, and prepare Nigerian SME survey dataset

library(tidyverse)
library(readxl)
library(janitor)

# 1. Load raw data (Update filename if using .xlsx)
raw_data <- read_csv("data/raw/nigeria_sme_survey_raw.csv")

# 2. Standardize variable names to snake_case
clean_data <- raw_data %>%
  clean_names()

# 3. Inspect structure and missing values
glimpse(clean_data)
print(colSums(is.na(clean_data)))

# 4. Anonymize and filter valid records
processed_data <- clean_data %>%
  select(-any_of(c("business_name", "owner_name", "phone_number", "email"))) %>%
  drop_na(smep, af, ir, col, fl, fs, firm_age) %>%
  mutate(
    af = as.numeric(af),
    col = as.factor(col)
  )

# 5. Export cleaned dataset
write_csv(processed_data, "data/processed/nigeria_sme_clean.csv")
print("Step 01 Complete: Cleaned data saved to data/processed/nigeria_sme_clean.csv")
