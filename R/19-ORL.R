(
  FIXE_FILIÈRES_PAIR
  %>% inner_join(ACTE)
  %>% filter(((
    between(dp_3char, "H60", "H95") | between(dr_3char, "H60", "H95")
    | between(dp_3char, "J30", "J39") | between(dr_3char, "J30", "J39")
    | between(dp_3char, "J01", "J03") | between(dr_3char, "J01", "J03")
    | between(dp_3char, "K00", "K14") | between(dr_3char, "K00", "K14")
    | between(dp_3char, "Q35", "Q37") | between(dr_3char, "Q35", "Q37")
    | between(dp_3char, "D10", "D11") | between(dr_3char, "D10", "D11")
    | dp %like% "J36%" | dr %like% "J36%"    
    | dp %like% "S02%" | dr %like% "S02%"    
)
    | (substr(acte, 1, 7) %in% c("FAFA011", "FAFA014","FAFA015","HDFA002",
                                  "FAFA004","FAFA003","FAFA006","FAFA012",
                                  "FAFA010","FAFA005","FAFA009",
                                  "FAFA008","FAFA013","FAFA002","FAFA001",
                                  "FAFA004","FAFA015","FAFA003","FAFA006",
                                  "FAFA009","FAFA012","FAFA010","FAFA005",
                                  "FAFA010","FAFA009","FAFA012","FAFA005",
                                  "FAFA001","FAFA002","CBLD003","CBGD001",
                                  "CBLD001",
                                  "CCGA001","CDMP002","CDLA004","CDLA003",
                                  "CDGA001","CDMP014",
                                  "GBFA002","GCFD002","GCFA006","GCFA007",
                                  "GCFD001","GCFA005","GCFA002","GCFA003",
                                  "GCFA004","GCFA001","LAFA006","ACFA020",
                                  "ACFA018","ACFA028","GBFA003","GBFA007",
                                  "GBFA001","GAFD001","GAFA011","GAFA007",
                                  "GAFA009","GAFA010","GAFA006","GAFA002",
                                  "GAFA005",
                                  "HCFA009","HCFA002","HCFA008","HCFA005",
                                  "HCFA010","HCFA006","HCFA013","HCFA004",
                                  "LBCA008","LACA013","LACA010","LACA009",
                                  "LACA015","LAGA002","LAGA003","LAGA005",
                                  "LAGA004","LACB009","LACA019","LBCA003",
                                  "LACA020","LBCA007","LACA007"
                                  ))
       | (substr(acte, 1, 4) %in% c("HBGD")))
    & ((((!between(dp_3char, "C00", "C14") ) & is.na(dr)) #?? pivot non tumoral malin
       | ((!between(dp_3char, "C00", "C14") ) & !(is.na(dr))))
    |(((!between(dp_3char, "C30", "C32") ) & is.na(dr)) #?? pivot non tumoral malin
    | ((!between(dp_3char, "C30", "C32") ) & !(is.na(dr))))
      ))
  %>%  filter(((!between(dr_3char, "C00", "C14")) | !(is.na(dp)))
               | ((!between(dr_3char, "C30", "C32")) | !(is.na(dp))))#?? pivot non tumoral malin 
  
  %>% select(ident)
  %>% distinct(ident)
  %>% mutate(filière = "ORL")
) -> IDENT_ORL

(
  FIXE_FILIÈRES_PAIR
  %>% rows_update(IDENT_ORL, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_IMPAIR)
)


(
  FIXE_FILIÈRES_IMPAIR
  %>% filter(filière %>% str_detect("ORL"))
  %>% count(filière, lib_gp)
  %>% collect()
  %>% arrange(n %>% desc)
) %>% pinf()

(
  FIXE_FILIÈRES_IMPAIR
  %>% filter(filière %>% str_detect("ORL"))
  %>% filter(str_detect(lib_gp, "Chirurgie de la peau"))
  %>% count(filière, lib_gp, ghm2, dp, dr)
  %>% arrange(desc(n))
) %>% collect() %>% pinf()


(
  FIXE_FILIÈRES_IMPAIR
  %>% count(filière)
  %>% arrange(desc(n)))

