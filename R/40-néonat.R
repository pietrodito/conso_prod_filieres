um_neonat <- c("04", "05", "06")
naissances_saines <- c( "15M05A", "15M06A", "15M07A", "15M08A")

(
  UM
  %>% inner_join(FIXE_FILIÈRES_IMPAIR %>% filter(! ghm2 %in% naissances_saines))
  %>% filter(age == "Néonat.")
  %>% filter(dp %like% "P%"
             | # OR
               lib_cas == "Nouveau-nés"
             | # OR
               type_rum_1 %in% um_neonat
             | # OR
               type_rum_2 %in% um_neonat)
  %>% select(ident)
  %>% distinct()
  %>% mutate(filière = "Néonat.")
) -> IDENT_NEONAT

(
  FIXE_FILIÈRES_IMPAIR
  %>% rows_update(IDENT_NEONAT, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_PAIR)
)

