(
  FIXE_FILIÈRES_PAIR
  %>% left_join(ACTE)
  %>% filter(
    dp %like% "M86%" | dr %like% "M86%"
    | dp %like% "A180%" | dr %like% "A180%"
    | (dp %like% "T814%" & substr(acte, 1, 7) %in% c("LBLB001",
      "ZZQP145","ZZPQ134","ZZQP147","ZZQP128","ZZQP155","ZZQP179",
      "ZZQP165","ZZQP122","ZZQP153","ZZQP117","ZZQP103","ZZQP110",
      "ZZQP108","ZZQP116","YYYY060"))
    | between(dp_3char, "M00", "M03") | between(dr_3char, "M00", "M03")
    | between(dp_3char, "M462", "M465") | between(dr_3char, "M462", "M465")
    | between(dp_3char, "T845", "T847") | between(dr_3char, "T845", "T847")
  )
  
  
  %>% select(ident)
  %>% distinct(ident)
  %>% mutate(filière = "Infections ostéoarticulaires")
) -> IDENT_INFECT_OSTEO

(
  FIXE_FILIÈRES_PAIR
  %>% rows_update(IDENT_INFECT_OSTEO, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_IMPAIR)
)

(
  FIXE_FILIÈRES_IMPAIR
  %>% filter(filière %>% str_detect("Infections ostéo"))
  %>% count(filière, lib_gp)
  %>% collect()
  %>% arrange(n %>% desc)
) %>% pinf()

(
  FIXE_FILIÈRES_IMPAIR
  %>% filter(filière %>% str_detect("Infections ostéo"))
  %>% filter(str_detect(lib_gp, "Oxy"))
  %>% count(filière, lib_gp, ghm2, dp, dr)
  %>% arrange(desc(n))
) %>% collect() %>% pinf()


(
  FIXE_FILIÈRES_IMPAIR
  %>% count(filière)
  %>% arrange(desc(n))
)


