(
  FIXE_FILIÈRES_IMPAIR
  %>% left_join(ACTE, by = join_by(ident == ident))
  %>% filter((!(ghm2 %like% "26%") & !(ghm2 %like% "22%")
             & !(dp %like% "S06%") & !(dr %like% "S06%")  
             & !(dp %like% "S05%") & !(dr %like% "S05%") 
             & !(dp %like% "S02%") & !(dr %like% "S02%") 
             & !(dp %like% "S26%") & !(dr %like% "S26%")  
             & !(dp %like% "S27%") & !(dr %like% "S27%")  
             & !(dp %like% "S36%") & !(dr %like% "S36%")  
             & !(dp %like% "S37%") & !(dr %like% "S37%")  )
  &
  (
    between(dp_3char, "S12", "S99") | between(dr_3char, "S12", "S99")
    | between(dp_3char, "T00", "T14") | between(dr_3char, "T00", "T14")
  ))
  %>% select(ident)
  %>% distinct()
  %>% mutate(filière = "Traumato. Ostéo.")
) -> IDENT_TRAUMATO_OSTEO

(
  FIXE_FILIÈRES_IMPAIR
  %>% rows_update(IDENT_TRAUMATO_OSTEO, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_PAIR)
)
