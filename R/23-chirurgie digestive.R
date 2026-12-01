(
  FIXE_FILIÈRES_PAIR
  %>% inner_join(ACTE)
  %>% filter(ghm2 %like% "06C%")
  %>% filter((
    between(dp_3char, "K35", "K46") | between(dr_3char, "K35", "K46")
    | between(dp_3char, "K56", "K57") | between(dr_3char, "K56", "K57")
    | between(dp_3char, "K60", "K62") | between(dr_3char, "K60", "K62")
    | dp %like% "K65%" | dr %like% "K65%"    
    | dp %like% "S36%" | dr %like% "S36%"    
    | dp %like% "T81%" | dr %like% "T81%"    
    | dp %like% "Z43%" | dr %like% "Z43%")
    & !(substr(acte, 1, 4) %in% c("HMFA", "HMFC"))
    & (((!dp %like% "C%") & is.na(dr)) #?? pivot non tumoral malin
       | ((!dp %like% "C%") & !(is.na(dr))))
  )
   %>%  filter((!dr %like% "C%") | !(is.na(dp))) #?? pivot non tumoral malin - beaucoup moins
  ## si on ajoute ce filtre
  
  %>% select(ident)
  %>% distinct(ident)
  %>% mutate(filière = "Chirurgie Dig.")
) -> IDENT_CHIR_DIG

(
  FIXE_FILIÈRES_PAIR
  %>% rows_update(IDENT_CHIR_DIG, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_IMPAIR)
)


(
  FIXE_FILIÈRES_IMPAIR
  %>% filter(filière %>% str_detect("Chirurgie Dig."))
  %>% count(filière, lib_gp)
  %>% collect()
  %>% arrange(n %>% desc)
) %>% pinf()

(
  FIXE_FILIÈRES_IMPAIR
  %>% filter(filière %>% str_detect("Chirurgie Dig."))
  %>% filter(str_detect(lib_gp, "Chir."))
  %>% count(filière, lib_gp, ghm2, dp, dr)
  %>% arrange(desc(n))
) %>% collect() %>% pinf()


(
  FIXE_FILIÈRES_IMPAIR
  %>% count(filière)
  %>% arrange(desc(n)))


(FIXE_FILIÈRES_IMPAIR
  %>% filter(ghm2 %like% "06C%")
# %>% filter(dr %like% "C%")
  %>% count())


(FIXE
  %>% filter(ghm2 %like% "06C%")
  # %>% filter(dr %like% "C%")
  %>% count())


(FIXE
  %>% filtre_HDF(col = codegeo)
  %>% filter(ghm2 %like% "06C%")
  # %>% filter(dr %like% "C%")
  %>% count())
