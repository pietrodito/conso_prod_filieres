
(
  ACTE
  %>% filter(
    (substr(acte,1,4) %in%
       c(
         "CAMA",
         "QAEA",
         "QCEA",
         "QZEA",
         "QZJA",
         "QZJP"
         )))
  %>% distinct(ident)
  %>% mutate(TOP_ACTE = 1L)
  %>% table_temporaire("TEMP_ACTE", indexes = "ident")
)


(
  FIXE_FILIÈRES
  %>% left_join(TEMP_ACTE)
  %>% filter(TOP_ACTE == 1L)
  %>% filter(dp %like% "A46%" | dr %like% "A46%"
             | dp %like% "I830%" | dr %like% "I830%"
             | dp %like% "I832%" | dr %like% "I832%"
             | dp %like% "L%" | dr %like% "L%"
             | between(dp_3char, "T20", "T35") | between(dr_3char, "T20", "T35"))

  %>% distinct(ident)
  %>% maj_filière(filière = "Dermato.")
)

