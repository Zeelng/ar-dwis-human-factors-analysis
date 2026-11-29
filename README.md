# Adaptive AR Work Instructions: Longitudinal Human Factors Analysis

[![Live Report](https://img.shields.io/badge/Live_Report-GitHub_Pages-1B9E77?style=for-the-badge)](https://zeelng.github.io/ar-dwis-human-factors-analysis/)

[**Read the Rendered Quarto Report →**](https://zeelng.github.io/ar-dwis-human-factors-analysis/)

An open, reproducible statistical companion to the longitudinal laboratory evaluation of an ontology-guided **Multi-Mode Augmented Reality (AR) Digital Work Instruction System (DWIS)** for High-Mix, Low-Volume (HMLV) manual assembly.

------------------------------------------------------------------------

\## Study Overview

This repository evaluates how three digital work instruction formats affect operator skill acquisition and perceived cognitive workload across repeated assembly sessions:

- **Instruction Formats:** `DigitalManual` (baseline), `HMD` (Full AR on Microsoft HoloLens 2), and `MultiMode` (ontology-guided adaptive assignment)

- **Assembly Tasks:** Two consumer electronics assemblies — **PC** and **Smartphone**

  - **Experimental Design:** $N = 15$ participants (`P01`–`P15`) × 2 products × 3 repeated sessions ($90$ observations) in a balanced 5–5–5 counterbalanced design
  - **Statistical Models:**
    - Log–log power-law linear mixed-effects model (`lme4`, `lmerTest`) for assembly completion time with participant random intercepts
  - Longitudinal linear mixed-effects model for per-session **NASA-TLX** perceived workload

  ------------------------------------------------------------------------

  \## Repository Structure

  ``` text
  ar-dwis-human-factors-analysis/
  ├── _quarto.yml                             # Quarto website configuration (renders to /docs)
  ├── index.qmd                               # Main reproducible analysis report & plots
  ├── about.qmd                               # Researcher profile & publications
  ├── 00_anonymize.R                          # De-identification & design-integrity script
  ├── data/
  │   └── processed/
  │       └── LearningModelData.csv           # De-identified dataset (P01–P15, 90 rows)
  └── docs/                                   # Rendered HTML site served via GitHub Pages
  ```

  > **Data Privacy:** Raw experimental logs and the randomized participant lookup key (`participant_id_key_PRIVATE.csv`) are excluded via `.gitignore` and stored strictly offline. Only de-identified records (`P01`–`P15`) sorted by participant, product, and session are published here.

  ------------------------------------------------------------------------

  \## Reproducing the Analysis

  1.  Clone the repository and open `ar-dwis-human-factors-analysis.Rproj` in RStudio.
  2.  Install the required R packages:

  ``` r
  install.packages(c("tidyverse", "lme4", "lmerTest", "broom.mixed", "ARTool", "simr", "knitr"))
  ```

  3.  Render the full Quarto site:

  ``` bash
  quarto render
  ```

  The rendered report will be generated in `docs/index.html`.

  ------------------------------------------------------------------------

  \## Planned Extensions

  - [x] **Baseline Reproducibility:** De-identified longitudinal dataset, `lme4` power-law learning-curve & NASA-TLX models, and trajectory plots
  - [ ] **Power Simulation (`simr`):** Simulation-based sample-size estimation for confirming learning-slope interactions at 80% power
  - [ ] **Non-Parametric & Error-Control Upgrades:** Aligned Rank Transform (`ARTool`) and Holm–Bonferroni / FDR adjustments for NASA-TLX subscales and usability ratings
  - [ ] **Error-Count Modelling:** Generalized Linear Mixed-Effects Model (Poisson / Negative Binomial) for discrete assembly errors

  ------------------------------------------------------------------------

  \## Related Publications

  - Gan, Z. L., Musa, S. N., & Yap, H. J. (2025). Machine learning on assembly guidance system ontology for manufacturing assembly. *Proceedings of the Institution of Mechanical Engineers, Part B: Journal of Engineering Manufacture*. https://doi.org/10.1177/09544054251395468
  - Gan, Z. L., Musa, S. N., & Yap, H. J. (2023). A review of the high-mix, low-volume manufacturing industry. *Applied Sciences*, 13(3), 1687. https://doi.org/10.3390/app13031687
  - Gan, Z. L., Musa, S. N., Yap, H. J., Liu, C., & Xu, Y. (2022). A conceptual framework of adaptive AR-based digital guidance system for high-mix low-volume manual assembly. *2022 27th International Conference on Automation and Computing (ICAC)*, 1–5. https://doi.org/10.1109/ICAC57885.2022.9909408

  ------------------------------------------------------------------------

  \## Author

  **Z.L. Gan** — Doctoral Researcher in Systems Engineering & Manufacturing, Faculty of Engineering, Universiti Malaya. \`\`\`\`\[cite: 5, 11\]
