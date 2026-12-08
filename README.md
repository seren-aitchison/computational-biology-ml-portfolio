# Computational Biology, Cheminformatics & Reproducible ML Portfolio

Portfolio of reproducible R pipelines bridging **medicinal chemistry and molecular biology** with **leakage-aware statistical modeling and automated pipeline execution**.

## Core Repositories

| Repository | Domain & Biological Question | Generalization & QC Safeguards | Engineering & Reproducibility |
| :--- | :--- | :--- | :--- |
| `bioinformatics-curve-model` | Dose-response Hill curves (`IC50`) & `NCI60` multi-lineage transcriptomics | Bootstrap `IC50` CIs, sample QC, BH FDR, stratified nested CV, composite feature ranking | Sequential `run_all.R` runner, timed steps, CSV + PNG outputs |
| `pharmacogenomics-drug-response-ml` | Clinical survival/risk (`NCCTG`) & `pIC50` biomarker modeling | Fold-isolated imputation/scaling, Cox C-index, calibration, permutation nulls, threshold net benefit | Modular numbered scripts with strict exit-code checks |
| `cheminformatics-sar-and-potency-ml` | Structure-activity (`pIC50`) potency across chemical series | Chemical-series group CV, group vs. random leakage audit, 95th-pct applicability domain, activity cliffs | Deterministic seeds and reproducible figure/table generation |
| `single-cell-expression-qc-and-clustering` | Single-cell QC, HVG selection, clustering & marker enrichment | Library-depth/mito filtering, excess-variance HVGs, `WSS` resolution sweep, cluster purity & margin | Staged `.rds` intermediate handoffs and self-contained runs |
| `statistical-methods-and-cv-bias-benchmark` | Multiple-testing control & high-dimensional CV bias (`p` vs `n`) | FDR vs. Bonferroni power/FDR, pre-CV vs. nested screening leakage, `k`-fold seed variance | Controlled Monte Carlo benchmarks with explicit assumptions |
| `multi-omics-integration-and-biomarker-qc` | Paired transcriptomic (`RNA`) & proteomic (`PROT`) integration | Missingness & batch-shift QC, single-layer vs. concatenated CV, bootstrap selection stability | Unified multi-layer preprocessing and cross-layer diagnostics |

## Dual-Track Positioning

* **PhD & Translational Research:** Combines medicinal chemistry intuition (analog series structure, physicochemical descriptors, potency shifts) with rigorous validation (group splits, null distributions, calibration, and applicability domains).
* **Data, ML & Technical Roles:** Emphasizes reproducible scripting, explicit error handling, standardized directory outputs, and clear separation between exploratory checks and validated metrics.

## Portfolio Audit

    Rscript scripts/verify_all_repos.R
