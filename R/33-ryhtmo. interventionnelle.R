(
  FIXE_FILIÈRES_PAIR
  %>% inner_join(ACTE)
  %>% filter(
    substr(acte, 1, 7) %in% c("DEGA003", "DEGF207","DEGF005","DEGF006",
                              "AAQP002","DEQP005","DEQD001","DEQF004",
                              "DEQF005",
                              "DEQP008","DEQF002","DEQF003","DEQF001"
    )
    | substr(acte, 1, 4) %in% c("DEPF", "DELF","DELA","DEKA")
    
  )
  %>% select(ident)
  %>% distinct(ident)
  %>% mutate(filière = "Rythmo. Inter.")
) -> IDENT_RYTHMO_INTER

(
  FIXE_FILIÈRES_PAIR
  %>% rows_update(IDENT_RYTHMO_INTER, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_IMPAIR)
)


(
  FIXE_FILIÈRES_IMPAIR
  %>% filter(filière %>% str_detect("Rythmo. Inter."))
  %>% count(filière, lib_gp)
  %>% collect()
  %>% arrange(n %>% desc)
) %>% pinf()

(
  FIXE_FILIÈRES_IMPAIR
  %>% filter(filière %>% str_detect("Rythmo. Inter."))
  %>% filter(str_detect(lib_gp, "Rhumatologie"))
  %>% count(filière, lib_gp, ghm2, dp, dr)
  %>% arrange(desc(n))
) %>% collect() %>% pinf()


(
  FIXE_FILIÈRES_IMPAIR
  %>% count(filière)
  %>% arrange(desc(n)))



