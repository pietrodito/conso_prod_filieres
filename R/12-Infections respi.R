(
  FIXE_FILIÈRES_IMPAIR
  %>% filter(
       dp %like% "J69%" | dr %like% "J69%"
    | dp %like% "U071%" | dr %like% "U071%"
    | dp %like% "U072%" | dr %like% "U072%"
    | between(dp_3char, "J09", "J22") |  between(dr_3char, "J09", "J22")
    | between(dp_3char, "J85", "J86") |  between(dr_3char, "J85", "J86")
    # TODO affiner tuberculose en filières
    | between(dp_3char, "A15", "A16") |  between(dr_3char, "A15", "A16")
    | dp %like% "A19%" | dr %like% "A19%"
  )
  %>% select(ident)
  %>% mutate(filière = "Infect. Respi.")
) -> IDENT_INFECTIONS_RESPI

(
  FIXE_FILIÈRES_IMPAIR
  %>% rows_update(IDENT_INFECTIONS_RESPI, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_PAIR)
)
