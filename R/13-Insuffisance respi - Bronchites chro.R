(
  FIXE_FILIÈRES_PAIR
  %>% filter(
    
      # Obésité, hypoventilation
      dp %like% "E662%" | dr %like% "E662%"
      # Apnée du sommeil
    | dp %like% "G473%" | dr %like% "G473%"
    
    | between(dp_3char, "J43", "J47")  |  between(dr_3char, "J43", "J47")
    
    | dp %like% "J96%"  | dr %like% "J96%"
    | dp %like% "J98%"  | dr %like% "J98%"
  )
  %>% select(ident)
  %>% mutate(filière = "Insuf. respi. chron.")
) -> IDENT_INSUFF_RESPI_BRONCHITES_CHRO

(
  FIXE_FILIÈRES_PAIR
  %>% rows_update(IDENT_INSUFF_RESPI_BRONCHITES_CHRO, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_IMPAIR)
)


