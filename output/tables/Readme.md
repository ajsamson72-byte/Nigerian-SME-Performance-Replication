# Nigerian SME Performance Replication Package

## 1. Overview & Research Question
This repository contains a reproducible R 4.4.3 empirical pipeline analyzing the financial determinants of Small and Medium Enterprise (SME) performance (`smep`) across 250 sampled Nigerian firms, extending Dabo (2006) with baseline HC1 robust regressions, moderation interactions, non-linear age dynamics, and maturity cohort splits.

## 2. Repository Structure
* `run_all.R` — Master controller executing all five analytical stages in isolated environments
* `data/raw/` — Raw survey input (`nigeria_sme_survey_raw.csv`)
* `data/processed/` — Anonymized, cleaned dataset (`nigeria_sme_clean.csv`)
* `scripts/01_import_clean.R` — Imports raw survey data, standardizes names, removes PII, and exports cleaned records
* `scripts/02_descriptive_analysis.R` — Generates summary statistics (`descriptive_stats.html`), collateral frequencies, and `smep_by_access.png`
* `scripts/03_correlation.R` — Computes pairwise correlations (`correlation_matrix.csv` and `correlation_plot.png`)
* `scripts/04_regression.R` — Estimates baseline OLS and HC1 robust standard error models (`regression_results.html`), VIFs, and Breusch–Pagan diagnostics
* `scripts/05_extensions.R` — Estimates moderation/interaction models (`af * col`, `ir * fl`), quadratic firm-age non-linearity, and young vs. mature SME sub-sample regressions (`extension_results.html` and `interaction_ir_fl.png`)
* `outputs/tables/` — Exported HTML and CSV tables
* `outputs/figures/` — High-resolution PNG figures
* `report/` — Survey questionnaire template and replication documentation
* `renv.lock` — Locked R 4.4.3 package environment (65 CRAN packages)

## 3. Data Source & Access
The empirical pipeline uses structured firm-level survey records (`nigeria_sme_survey_raw.csv`, $N = 250$) capturing SME performance (`smep`), financial access (`af`), nominal interest rates (`ir`), collateral requirements (`col`), financial literacy (`fl`), firm size (`fs`), and firm age (`firm_age`). Stage 1 (`01_import_clean.R`) scrubs all survey identifiers and Personally Identifiable Information (PII) prior to saving `data/processed/nigeria_sme_clean.csv`. *(Note: Ensure `nigeria_sme_survey_raw.csv` is present in `data/raw/` before execution, or verify `data_included` status in `submission.txt`.)*

## 4. Software Requirements
* **R Version:** R 4.4.3
* **Dependency Management:** `renv` 1.3.1 (all 65 direct and transitive CRAN dependencies pinned via SHA-256 hashes in `renv.lock`)

## 5. How to Reproduce (One-Command Build)
1. Clone this repository and open R in the project root directory.
2. Restore the locked package environment:
   ```r
   renv::restore()
   ```
3. Execute the entire analytical pipeline end-to-end with one command:
   ```r
   source("run_all.R")
   ```

## 6. Expected Outputs
Running `source("run_all.R")` deterministically regenerates:
* **Cleaned Data:** `data/processed/nigeria_sme_clean.csv`
* **Tables (`outputs/tables/`):** `descriptive_stats.html`, `correlation_matrix.csv`, `regression_results.html`, `extension_results.html`
* **Figures (`outputs/figures/`):** `smep_by_access.png`, `correlation_plot.png`, `interaction_af_col.png`, `interaction_ir_fl.png`
Add complete 6-section README.md