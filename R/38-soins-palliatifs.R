(
  FIXE_FILIÈRES_IMPAIR
  %>% mutate(filière = if_else(ghm2 %like% "23Z02%", "Soins palliatifs", filière))
  %>% table_temporaire(FIXE_FILIÈRES_PAIR)
)

