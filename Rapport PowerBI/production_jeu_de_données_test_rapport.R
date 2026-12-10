library(dplyr)
library(purrr)
library(tidyr)

df <- read_csv("out/filières_GHT_2025.csv")

# Colonnes individuelles (hors couple finess/ght_finess et hors n)
cols_simples <- setdiff(names(df), c("finess", "ght_finess", "n"))

# 1. Extraire les couples uniques (finess, ght_finess) réellement observés
blocs_modalites <- c(
  list(
    df %>%
      distinct(finess, ght_finess) %>%
      mutate(.rang = row_number())
  ),
  map(cols_simples, function(col) {
    df %>%
      distinct(.data[[col]]) %>%
      mutate(.rang = row_number())
  })
)

# 2. Nombre minimum de lignes = max du nombre de modalités / couples sur un bloc
n_lignes_min <- map_int(blocs_modalites, nrow) %>% max()

# 3. Assembler en recyclant chaque bloc jusqu'à n_lignes_min
faux_df <- function(Année) {
  map(blocs_modalites, function(tbl) {
    tbl %>%
      slice(rep(seq_len(nrow(tbl)), length.out = n_lignes_min)) %>%
      select(-.rang)
  }) %>%
    list_cbind() %>%
    mutate(n = sample(1000L:10000L, size = n(), replace = TRUE)) %>%
    select(all_of(names(df))) %>%
    mutate(Année = {{ Année }})
}

faux_df <- bind_rows(
  faux_df(2025),
  faux_df(2024),
  faux_df(2023),
  faux_df(2022),
  faux_df(2021),
  faux_df(2020),
  faux_df(2019),
  faux_df(2018),
  faux_df(2017)
)


write_csv(faux_df, "Rapport PowerBI/data/données_test_rapport.csv")
