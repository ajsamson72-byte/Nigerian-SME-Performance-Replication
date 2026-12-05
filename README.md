# Nigerian SME Performance Replication Package

Reproducible empirical pipeline analyzing determinants of Nigerian Small and Medium Enterprise (SME) performance (`smep`), including baseline OLS/robust regressions and moderation/heterogeneity extensions.

## Repository Structure

- `data/raw/` — Raw survey input (`nigeria_sme_survey_raw.csv`)
- `data/processed/` — Anonymized, cleaned dataset (`nigeria_sme_clean.csv`)
- `scripts/`
  - `01_import_clean.R` — Imports raw survey data, standardizes names, removes PII, and exports cleaned records
  - `02_descriptive_analysis.R` — Generates summary statistics (`descriptive_stats.html`), collateral frequencies, and `smep_by_access.png`
  - `03_correlation.R` — Computes pairwise correlations (`correlation_matrix.csv` and `correlation_plot.png`)
  - `04_regression.R` — Estimates baseline OLS and HC1 robust standard error models (`regression_results.html`), VIFs, and Breusch–Pagan diagnostics
  - `05_extensions.R` — Estimates moderation/interaction models (`af * col`, `ir * fl`), quadratic firm-age non-linearity, and young vs. mature SME sub-sample regressions (`extension_results.html` and `interaction_ir_fl.png`)
- `outputs/tables/` — Exported HTML and CSV tables
- `outputs/figures/` — High-resolution PNG figures
- `report/` — Survey questionnaire template
- `renv.lock` — Locked R 4.4.3 package environment for full reproducibility

## How to Reproduce

1. Restore the R package environment:
   ```r
   renv::restore()
   ```
2. Run the scripts sequentially from the project root:
   ```bash
   Rscript scripts/01_import_clean.R
   Rscript scripts/02_descriptive_analysis.R
   Rscript scripts/03_correlation.R
   Rscript scripts/04_regression.R
   Rscript scripts/05_extensions.R
   ```
