(
  FIXE_FILIÈRES_IMPAIR
  %>% filter(dp %like% "M353%" | dr %like% "M353%"
             | between(dp_3char, "M05", "M14") | between(dr_3char, "M05", "M14")
             | between(dp_3char, "M45", "M461") | between(dr_3char, "M45", "M461")
             | between(dp_3char, "M80", "M94") | between(dr_3char, "M80", "M94")
             | between(dp_3char, "M05", "M14") | between(dr_3char, "M05", "M14"))
  %>% filter(!(dp %like% "Z51%"))
  %>% select(ident)
  %>% distinct()
  %>% mutate(filière = "Rhumato. Inf.")
) -> IDENT_RHUMATO_INF
(
  FIXE_FILIÈRES_IMPAIR
  %>% rows_update(IDENT_RHUMATO_INF, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_PAIR)
)

