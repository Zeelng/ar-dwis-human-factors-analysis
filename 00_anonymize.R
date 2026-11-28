library(tidyverse)

# 1. Read raw file from the git-ignored folder
raw <- read_csv("data/raw/PrelimLearningModelData.csv", show_col_types = FALSE)

# 2. Randomly map the 15 raw IDs to P01–P15 (breaks sign-in order)
set.seed(2026)
id_map <- tibble(
  participant = sample(unique(raw$participant)),
  participant_anon = sprintf("P%02d", seq_len(n_distinct(raw$participant)))
)

# 3. Save private lookup key in data/raw/ (stays local, never committed)
write_csv(id_map, "data/raw/participant_id_key_PRIVATE.csv")

# 4. Replace IDs, drop raw names, and sort by anonymous ID to erase original row order
anon <- raw |>
  left_join(id_map, by = "participant") |>
  select(
    participant = participant_anon,
    session, product, method, completion_time, nasa_tlx
  ) |>
  arrange(participant, product, session)

# 5. Export clean dataset for your Quarto report
write_csv(anon, "data/processed/LearningModelData.csv")

# Quick check: verify only P01–P15 remain
print(unique(anon$participant))
head(anon, 10)

#---------------------------NEW UPDATED CODE--------------------------#
library(tidyverse)

raw    <- read_csv("data/raw/PrelimLearningModelData.csv", show_col_types = FALSE)
id_map <- read_csv("data/raw/participant_id_key_PRIVATE.csv", show_col_types = FALSE)

anon <- raw |>
  left_join(id_map, by = "participant") |>
  select(participant = participant_anon, session, product, method, completion_time, nasa_tlx) |>
  arrange(participant, product, session)

write_csv(anon, "data/processed/LearningModelData.csv")

# Instant check: Row 1 MUST show P01, 1, PC, HMD, 1201.67, 31
head(anon, 1)

read.csv("data/raw/participant_id_key_PRIVATE.csv")