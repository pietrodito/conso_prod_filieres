(
  ACTE
  %>% filter(acte %like% "B%")
  %>% distinct(ident)
  %>% mutate(TOP_ACTE = 1L)
  %>% table_temporaire(TOP_ACTE, indexes = "ident")
)

(
  FIXE_FILIÈRES
  %>% left_join(ACTE)
  %>% filter(TOP_ACTE == 1L)
  %>% filter(ghm2 %like% "02%"
             | dp %like% "S05%" | dr %like% "S05%"
             | dp %like% "T15%" | dr %like% "T15%"
             | between(dp_3char, "H00", "H59") | between(dr_3char, "H00", "H59"))
  
  %>% filter( ! dp %like% "C69%" & ! dr %like% "C69%") 
  
  %>% distinct(ident)
  %>% maj_filière("Ophtalmo.")
)

dbRemoveTable(connexion(), "TOP_ACTE")