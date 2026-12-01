(
  FIXE_FILIÈRES_IMPAIR
  %>% left_join(ACTE, by = join_by(ident == ident))
  %>% filter(dp %like% "G45%"| dr %like% "G45%"
             | dp %like% "G46%" | dr %like% "G46%"
             | between(dp_3char, "I60", "I64") | between(dr_3char, "I60", "I64")
             | acte %like% "EAJF341%"
             | acte %like% "EANF002%")
  ##EAJF341  Évacuation de thrombus d'artère intracrânienne par voie artérielle transcutanée
  ##EANF002  Fibrinolyse in situ suprasélective d'artère intracrânienne par voie artérielle transcutanée
  %>% filter(!between(dp_3char, "I65", "I66") & !between(dr_3char, "I65", "I66")
             & !(dp %like% "I69%")
             & !(dp %like% "Z50%")
             & !(dp %like% "Z09%")
             & !(dp %like% "G454%")
             & !(dr %like% "G454%"))
  
  %>% select(ident)
  %>% distinct()
  %>% mutate(filière = "AIT AVC")
) -> IDENT_AIT_AVC

(
  FIXE_FILIÈRES_IMPAIR
  %>% rows_update(IDENT_AIT_AVC, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_PAIR)
)