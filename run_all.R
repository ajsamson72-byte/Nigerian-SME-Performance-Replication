# run_all.R
# Master replication script: executes the complete 5-step pipeline sequentially

scripts <- c(
  "code/01_import_clean.R",
  "code/02_descriptive_analysis.R",
  "code/03_correlation.R",
  "code/04_regression.R",
  "code/05_extensions.R"
)

for (s in scripts) {
  message("\n=== Running: ", s, " ===")
  source(s, local = new.env())
}

message("\nAll replication steps (01-05) completed successfully!")
