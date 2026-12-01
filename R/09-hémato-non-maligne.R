(
  DIAG 
  %>% filter(typ_diag > 2 & diag %like% "K92%")
  %>% distinct(ident)
  %>% select(ident)
  %>% mutate(filière = "Digestif")
) -> IDENT_HEMORRAGIE_DIG

(
  FIXE_FILIÈRES_PAIR
  %>% filter(between(dp_3char, "D50", "D89") | between(dr_3char, "D50", "D89"))
  %>% distinct(ident)
  %>% mutate(filière = "Hémato. non maligne")
  %>% rows_update(IDENT_HEMORRAGIE_DIG, unmatched = "ignore")
) -> IDENT_HEMATO_NON_MALIGNE

(
  FIXE_FILIÈRES_PAIR
  %>% rows_update(IDENT_HEMATO_NON_MALIGNE, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_IMPAIR)
)

