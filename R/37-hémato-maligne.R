(
  DIAG
  %>% filter(typ_diag %in% c("3", "4", "5"),
             between(str_sub(diag, end = 3L), "C81", "C96")
             | # OU
               between(str_sub(diag, end = 3L), "D45", "D47")
  )
  %>% select(ident)
) -> IDENT_DAS_HEMOPATHIE

(
  FIXE_FILIÈRES_PAIR
  %>% filter(dp %in% c("D611", "D70"))
  %>% inner_join(IDENT_DAS_HEMOPATHIE)
  %>% select(ident)
) -> IDENT_APLASIE_HEMOPATHIIE

(
  FIXE_FILIÈRES_PAIR
  %>% filter(
    dp == "T860"
    | # OU
    between(str_sub(dp, end = 3L), "C81", "C96")
    | # OU
      between(str_sub(dp, end = 3L), "D45", "D47")
    | # OU
      (dp %like% "Z51%" & (
        between(str_sub(dr, end = 3L), "C81", "C96")
        | # OU
          between(str_sub(dr, end = 3L), "D45", "D47")
      ))
    | # OU
      (between(str_sub(ghm2, end = 5L), "27Z02", "27Z05"))
  )
  %>% select(ident)
) -> IDENT_HEMATO_MALIGNE


(
  FIXE_FILIÈRES_PAIR
  %>% rows_update(
    union( # permet de supprimer les doublous !!!
      IDENT_APLASIE_HEMOPATHIIE,
      IDENT_HEMATO_MALIGNE)
    %>% mutate(filière = "Hémato. maligne"),
    unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_IMPAIR)
)


