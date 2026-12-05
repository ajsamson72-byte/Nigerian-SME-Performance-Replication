# run_all.R
# Master replication script: executes the complete 5-step pipeline sequentially

scripts <- c(
  "scripts/01_import_clean.R",
  "scripts/02_descriptive_analysis.R",
  "scripts/03_correlation.R",
  "scripts/04_regression.R",
  "scripts/05_extensions.R"
)

for (s in scripts) {
  message("\n=== Running: ", s, " ===")
  source(s, local = new.env())
}

message("\nAll replication steps (01-05) completed successfully!")
