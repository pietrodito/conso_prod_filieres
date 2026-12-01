(
  FIXE_FILIÈRES_IMPAIR
  %>% inner_join(DIAG)
  %>% filter(typ_diag > 2 & diag %like% "I50%")
  %>% filter(dp %like% "J81%" | dr %like% "J81%")
  %>% select(ident)
  %>% distinct(ident)
) -> IDENT_OAP



(
  FIXE_FILIÈRES_IMPAIR
  %>% filter(
    dp %like% "I50%" | dr %like% "I50%"
    | dp %like% "I110%" | dr %like% "I110%"
    | dp %like% "I130%" | dr %like% "I130%"
    | dp %like% "I132%" | dr %like% "I132%"
    | between(dp_3char, "I42", "I43") |  between(dr_3char, "I42", "I43")
  )
  %>% select(ident)
  %>% union(IDENT_OAP)
  %>% distinct(ident)
  %>% mutate(filière = "Insuff. Card.")
) -> IDENT_INSUFF_CARD

(
  FIXE_FILIÈRES_IMPAIR
  %>% rows_update(IDENT_INSUFF_CARD, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_PAIR)
)


