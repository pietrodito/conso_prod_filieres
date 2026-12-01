(
  FIXE_FILIÈRES_PAIR
  %>% inner_join(ACTE)
  %>% filter(
    substr(acte, 1, 7) %in% c("HMQH005", "HMQH002","HPHB003","HPJB001",
                              "EHCF002","EHAF004","EHPF001","EHNF001",
                              "EZSA005")
    | substr(acte, 1, 4) %in% c("HMFA", "HMFC")
    | between(dp_3char, "K70", "K87") | between(dr_3char, "K70", "K87")
    | between(dp_3char, "B15", "B19") | between(dr_3char, "B15", "B19")
    | between(dp_3char, "R17", "R18") | between(dr_3char, "R17", "R18")
    | dp %like% "I85%" | dr %like% "I85%"
    | ghm2 %like% "27C02%"
  )
  %>% select(ident)
  %>% distinct(ident)
  %>% mutate(filière = "Hépato. bilio.")
) -> IDENT_HEPATO_BILIO

(
  FIXE_FILIÈRES_PAIR
  %>% rows_update(IDENT_HEPATO_BILIO, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_IMPAIR)
)


