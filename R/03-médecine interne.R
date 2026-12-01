(
  FIXE_FILIÈRES_PAIR
  %>% filter(
      between(dp_3char, "M30", "M36") | between(dr_3char, "M30", "M36")
    | between(dp_3char, "D80", "D84") | between(dr_3char, "D80", "D84")
    | dp %like% "D86%" | dr %like% "D86%"
    | dp %like% "E85%" | dr %like% "E85%"
    | dp %like% "D89%" | dr %like% "D89%"
    | dp %like% "R50%" | dr %like% "R50%"
    | dp %like% "R53%" | dr %like% "R53%"
    | dp %like% "R634%" | dr %like% "R634%"
    | dp %like% "R59%" | dr %like% "R59%"
  )
   %>% filter(! (dp %like% "M353%") & ! (dr %like% "M353%")
  )
  %>% select(ident)
  %>% distinct(ident)
  %>% mutate(filière = "Médecine interne")
) -> IDENT_MEDECINE_INTERNE

(
  FIXE_FILIÈRES_PAIR
  %>% rows_update(IDENT_MEDECINE_INTERNE, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_IMPAIR)
)
