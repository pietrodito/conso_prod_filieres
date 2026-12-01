(
  FIXE_FILIÈRES_PAIR
  %>% mutate(filière = if_else(lib_cas == "Obstétrique", lib_cas, filière))
  %>% table_temporaire(FIXE_FILIÈRES_IMPAIR)
)


