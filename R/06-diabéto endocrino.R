(
  FIXE_FILIÈRES_IMPAIR
  %>% left_join(ACTE)
  %>% filter(
    (
      (between(dp_3char, "E10", "E16")) | (between(dr_3char, "E10", "E16"))
      | # OR
        (between(dp_3char, "E00", "E07")) | (between(dr_3char, "E00", "E07"))
      | # OR
        (between(dp_3char, "E20", "E35")) | (between(dr_3char, "E20", "E35"))
      | # OR
        (between(dp_3char, "E70", "E90")) | (between(dr_3char, "E70", "E90"))
      | # OR
        acte %like% "KCFA00%"
      | # OR
        acte %like% "KCMA%"
      | # OR
        acte %like% "KDF%"
      | # OR
        acte %like% "KEF%"
    )
    & # exclusion lactose, fibrose, amylose, hypovolémie,....
      (
        ! (dp_3char %like% "E73%" | dr_3char %like% "E73%" # LACTOSE
           | 
             between(dp_3char, "E84", "E88") | between(dr_3char, "E84", "E88") 
        ))
  )
  %>% select(ident, dp, dr)
  %>% mutate(filière = if_else(
    (between(str_sub(dp, end = 3L), "E10", "E16"))
    | # OR
      (! is.na(dr) & (between(str_sub(dr, end = 3L), "E10", "E16")))
    , "Diabéto."
    , "Endocrino."))
  %>% distinct(ident, filière)
) -> IDENT_DIABETO_ENDOCRINO


(
  FIXE_FILIÈRES_IMPAIR
  %>% rows_update(IDENT_DIABETO_ENDOCRINO, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_PAIR)
)

