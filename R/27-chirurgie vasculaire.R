(
  FIXE_FILIÈRES_PAIR
  %>% inner_join(ACTE)
##  %>% filter(ghm2 %like% "%")
  %>% filter(((
    between(dp_3char, "I70", "I79") | between(dr_3char, "I70", "I79")
    | between(dp_3char, "I65", "I66") | between(dr_3char, "I65", "I66")
    | between(dp_3char, "I86", "I87") | between(dr_3char, "I86", "I87")
    | dp %like% "I83%" | dr %like% "I83%"    
    | dp %like% "T823%" | dr %like% "T823%"    
    | dp %like% "T825%" | dr %like% "T825%"    
    | dp %like% "T828%" | dr %like% "T828%")
    | (substr(acte, 1, 7) %in% c("EBFA008", "EBFA012","EBFA015","EBFA016",
                                  "EBFA006","EBFA002","EBFA003","EBFA010",
                                  "EBFA009",
                                  "EZCA001",
                                  "DGPF002","DGGA004","DGLF001","EDLF007",
                                  "DGLF002","DGLF005","DGLF003","DGAF004",
                                  "DGFA005","DGFA007",
                                  "DFAA003","DFAA002","EPCA002","EZCA004",
                                  "EEAA002","EDAA002","DFAA004","DFAA005",
                                  "DGAA005","DGAA006","DGAA004","DGAA003",
                                  "DGAA002","EBFA016","DZSA001","EBFA002",
                                  "EBAA002",
                                  "EPFA005","EPFA004","EPFA001","EZFA001",
                                  "EZFA002","EZFA004","EZFA003","ACFA018",
                                  "ACFA028","EJFB001","EJFA002","EJFA006",
                                  "EJFA004","EJFA007","EJFA008","EJFA009")))
    
    
    & (((!dp %like% "I832%") ))
  )
###  %>%  filter((!dr %like% "C%") | !(is.na(dp))) #?? pivot non tumoral malin - beaucoup moins
  ## si on ajoute ce filtre
  
  %>% select(ident)
  %>% distinct(ident)
  %>% mutate(filière = "Chirurgie Vasculaire")
) -> IDENT_CHIR_VASC

(
  FIXE_FILIÈRES_PAIR
  %>% rows_update(IDENT_CHIR_VASC, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_IMPAIR)
)


(
  FIXE_FILIÈRES_IMPAIR
  %>% filter(filière %>% str_detect("Chirurgie Vasculaire"))
  %>% count(filière, lib_gp)
  %>% collect()
  %>% arrange(n %>% desc)
) %>% pinf()

(
  FIXE_FILIÈRES_IMPAIR
  %>% filter(filière %>% str_detect("Chirurgie Vasculaire"))
 # %>% filter(str_detect(lib_gp, "Chir."))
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

