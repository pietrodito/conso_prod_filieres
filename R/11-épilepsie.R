(
  FIXE_FILIÈRES_PAIR
  %>% filter(
             dp %like% "G40%"
             | #OR
             dr %like% "G40%"
             | #OR
             dp %like% "G41%"
             | #OR
             dr %like% "G41%"
             | #OR
             dp %like% "R568%"
             | #OR
             dr %like% "R568%"
            | #OR
             dp %like% "R560%"
             | #OR
             dr %like% "R560%")
  %>% filter(! (dp %like% "F103%")
             &
             ! (dr %like% "F103%")
             &
             ! (dp %like% "F104%")
             &
             ! (dr %like% "F104%"))
  %>% select(ident)
  %>% mutate(filière = "Épilepsie")
) -> IDENT_EPILEPSIE

(
  FIXE_FILIÈRES_PAIR
  %>% rows_update(IDENT_EPILEPSIE, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_IMPAIR)
)

