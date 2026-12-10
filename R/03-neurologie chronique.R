(
  FIXE_FILIÈRES
  %>% filter(
      between(dp_3char, "G10", "G37") | between(dr_3char, "G10", "G37")
    | between(dp_3char, "G60", "G73") | between(dr_3char, "G60", "G73")
    | between(dp_3char, "F00", "F03") | between(dr_3char, "F00", "F03")
  )
  %>% select(ident)
  %>% maj_filière("Neuro. Chronique")
)


