(
  FIXE_FILIÈRES_IMPAIR
  %>% filter(
    dp %like% "I26%" | dr %like% "I26%"
    | between(dp_3char, "I80", "I82")  | between(dr_3char, "I80", "I82") 
  )
  
  %>% select(ident)
  %>% distinct()
  %>% mutate(filière = "Thrombolies veineuses")
) -> IDENT_THROMBOLIES_VEINEUSES

(
  FIXE_FILIÈRES_IMPAIR
  %>% rows_update(IDENT_THROMBOLIES_VEINEUSES, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_PAIR)
)
