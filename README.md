# Financing of Small and Medium-Sized Enterprises in Nigeria
**Updated Empirical Research and Replication Guide**

## 1. Project Overview
This project is an updated empirical investigation of financing constraints faced by small and medium-sized enterprises (SMEs) in Nigeria and how access to finance relates to business performance. Informed by Danjuma Adamu Dabo's (2006) doctoral thesis (*Financing of Small and Medium Sized Enterprises in Nigeria*), this repository provides a clean, reproducible R workflow for VS Code.

## 2. Folder Structure
```text
Nigeria_SME_Replication/
├── README.md
├── .gitignore
├── data/
│   ├── raw/                       # Place original survey CSV/Excel here (do not overwrite)
│   └── processed/                 # Cleaned analysis dataset exported by 01_import_clean.R
├── scripts/
│   ├── 01_import_clean.R          # Data loading, anonymization, and cleaning
│   ├── 02_descriptive_analysis.R  # Summary statistics and exploratory charts
│   ├── 03_correlation.R           # Correlation matrix and heatmap
│   └── 04_regression.R            # OLS/Logit regression and diagnostic tests
├── outputs/
│   ├── tables/                    # Exported HTML and CSV tables
│   └── figures/                   # Exported PNG plots
├── report/                        # Final 5-chapter research report (.docx)
└── literature/                    # Reference papers (download Dabo 2006 thesis here)
```

## 3. Software Setup (VS Code + R)
1. Install **R** from https://cran.r-project.org/ (add to system `PATH` on Windows).
2. Install **Visual Studio Code** from https://code.visualstudio.com/.
3. Install the **R** extension (`REditorSupport.r`) in VS Code.
4. Open the VS Code terminal, launch `R`, and install required packages:
   ```r
   install.packages(c("tidyverse", "readxl", "janitor", "car", "lmtest", "sandwich", "stargazer", "ggplot2", "corrplot"))
   ```

## 4. Variables & Empirical Model
- `smep`: SME Performance (sales growth, profitability, or composite index)
- `af`: Access to Finance (1 = obtained external finance, 0 = did not, or access score)
- `ir`: Interest Rate / Borrowing Cost
- `col`: Collateral (whether collateral was required or available)
- `fl`: Financial Literacy score
- `fs`: Firm Size (employee count or turnover band)
- `firm_age`: Years since business began operating

**Baseline OLS Specification:**
$$\text{SMEP}_i = \beta_0 + \beta_1\text{AF}_i + \beta_2\text{IR}_i + \beta_3\text{COL}_i + \beta_4\text{FL}_i + \beta_5\text{FS}_i + \beta_6\text{FirmAge}_i + \varepsilon_i$$

## 5. How to Run
1. Place your collected survey file in `data/raw/nigeria_sme_survey_raw.csv`. (Do not fabricate data).
2. Open this folder in VS Code (`File -> Open Folder`).
3. Run `scripts/01_import_clean.R` through `scripts/04_regression.R` in numerical order.
