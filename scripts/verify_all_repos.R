repos <- c(
  "bioinformatics-curve-model",
  "pharmacogenomics-drug-response-ml",
  "cheminformatics-sar-and-potency-ml",
  "single-cell-expression-qc-and-clustering",
  "statistical-methods-and-cv-bias-benchmark",
  "multi-omics-integration-and-biomarker-qc"
)

base_dir <- path.expand("~/Desktop")

results <- lapply(repos, function(r) {
  repo_path <- file.path(base_dir, r)
  runner_path <- file.path(repo_path, "scripts", "run_all.R")
  readme_path <- file.path(repo_path, "README.md")

  data.frame(
    repo = r,
    exists = dir.exists(repo_path),
    has_run_all = file.exists(runner_path),
    has_readme = file.exists(readme_path),
    stringsAsFactors = FALSE
  )
})

summary_df <- do.call(rbind, results)
print(summary_df, row.names = FALSE)

if (!all(summary_df$exists & summary_df$has_run_all & summary_df$has_readme)) {
  stop("One or more portfolio repositories are missing required files.", call. = FALSE)
}
message("Portfolio verification passed across all repositories.")
