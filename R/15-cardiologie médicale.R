(
  FIXE_FILIÈRES_PAIR
  %>% left_join(ACTE)
  %>% filter(
    dp %like% "I10%" | dr %like% "I10%"
    | dp %like% "I15%" | dr %like% "I15%"
    | dp %like% "I27%" | dr %like% "I27%"
    | dp %like% "R00%" | dr %like% "R00%"
    | dp %like% "R07%" | dr %like% "R07%"
    | dp %like% "R55%" | dr %like% "R55%"
    | between(dp_3char, "I20", "I25") | between(dr_3char, "I20", "I25")
    | (between(dp_3char, "I30", "I32") & (!(filière == "Chir. card.")))
    | (between(dr_3char, "I30", "I32") & (!(filière == "Chir. card.")))
    | between(dp_3char, "I40", "I41") | between(dr_3char, "I40", "I41")
    | between(dp_3char, "I05", "I08") | between(dr_3char, "I05", "I08")
    | #OR
      (between(dp_3char, "I34", "I39") & (is.na(acte)))
    | (between(dr_3char, "I34", "I39") & (is.na(acte)))
    | #OR
      (between(dp_3char, "I44", "I49") & (!(filière == "Rythmo. Interv.")))
    | (between(dr_3char, "I44", "I49") & (!(filière == "Rythmo. Interv.")))
  )
  
  
  %>% select(ident)
  %>% mutate(filière = "Cardio. méd.")
) -> IDENT_CARDIO_MED

(
  FIXE_FILIÈRES_PAIR
  %>% rows_update(IDENT_CARDIO_MED, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_IMPAIR)
)

