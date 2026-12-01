(
  FIXE_FILIÈRES_IMPAIR
  %>% left_join(ACTE)
  %>% filter((dp %like% "Z30%" | dr %like% "Z30%"
              | dp %like% "Z31%" | dr %like% "Z31%"
              | dp %like% "O04%" | dr %like% "O04%"
              | between(dp_3char, "N70", "N77") | between(dr_3char, "N70", "N77")
              | between(dp_3char, "N80", "N98") | between(dr_3char, "N80", "N98")
              | between(dp_3char, "N60", "N64") | between(dr_3char, "N60", "N64")
              | between(dp_3char, "D25", "D28") | between(dr_3char, "D25", "D28"))
             | substr(acte, 1, 7) %in% c("JKFA021","JKFA018","JKFA015","JKFA024",
                                         "JKFA025","JKFA028","JKFA004","JKFA014",
                                         "JKFA013","JKFA002","JKFA005","JKFA001",
                                         "JKFA006","JKFA012","JKFA007","JKFA029",
                                         "JKFA026","JKFC002","JKFC003","JKFC005",
                                         "JKFC006","JKFA032","JNFA001",
                                         "JKFA022","JKFA016","JKFC001","JKFC004",
                                         "JKFA033",
                                         "JKQE002","JKQE001","ZCQC001","JKGE002",
                                         "JKFE001","JKNE001","JKGE001","JKFE002",
                                         "JKPE002","JKPE002","JKPE001","JJLE001",
                                         "JJPE001","JKPJ001","JKPC001",
                                         "JJQC001","HPQC001","JJPC002","JJPC004",
                                         "JJPC003","JKGC001","JJFC009","JJFC010",
                                         "JDSC024","JJJC001","JJFC008","JJFC004",
                                         "ADPC001","ADPC002","JJCC002","JJCC003",
                                         "HHFA027","HJFA009","HJFA008",
                                         "JDDB001","JLDA003","JDDA006","JDDA005",
                                         "JDDA004","JRGA004","JRGC001","JRPA001",
                                         "JRGA003","JDDB005","JDDB007","JRGA001",
                                         "JRGA002",
                                         "JJFJ001","JJFC011")
             & ((((!between(dp_3char, "C50", "C58")) & is.na(dr)) 
                | ((!between(dp_3char, "C50", "C58")) & !(is.na(dr)))
                | ((!between(dr_3char, "C50", "C58")))
                | (!between(dp_3char, "D05", "D07")) & is.na(dr)) 
             | ((!between(dp_3char, "D05", "D07")) & !(is.na(dr)))
             | ((!between(dr_3char, "D05", "D07")))))
  
  
 
  %>% select(ident)
  %>% distinct()
  %>% mutate(filière = "Gynéco.")
) -> IDENT_GYNECO
(
  FIXE_FILIÈRES_IMPAIR
  %>% rows_update(IDENT_GYNECO, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_PAIR)
)


(
  FIXE_FILIÈRES_PAIR
  %>% filter(filière %>% str_detect("Gynéco"))
  %>% count(filière, lib_gp)
  %>% collect()
  %>% arrange(n %>% desc)
) %>% pinf()

(
  FIXE_FILIÈRES_PAIR
  %>% filter(filière %>% str_detect("Gynéco"))
  %>% filter(str_detect(lib_gp, "Méd"))
  %>% count(filière, lib_gp, ghm2, dp, dr)
  %>% arrange(desc(n))
) %>% collect() %>% pinf()


(
  FIXE_FILIÈRES_PAIR
  %>% count(filière)
  %>% arrange(desc(n))
)


