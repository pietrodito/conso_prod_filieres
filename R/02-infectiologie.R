(
  FIXE_FILIÈRES
  %>% filter(

    dp %like% "A%" | dr %like% "A%"
    | dp %like% "B%" | dr %like% "B%"
    | dp %like% "R572%" | dr %like% "R572%"
    | dp %like% "R65%" | dr %like% "R65%"
    | dp %like% "I33%" | dr %like% "I33%"
    | dp %like% "R50%" | dr %like% "R50%"
    | dp %like% "T802%" | dr %like% "T802%"
    | between(dp_3char, "G00", "G07") | between(dr_3char, "G00", "G07")
    | between(dp_3char, "T826", "T827") | between(dr_3char, "T826", "T827")
  )

  %>% distinct(ident)
  %>% maj_filière("Infectiologie")
)

