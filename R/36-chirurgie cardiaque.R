####Nouvelle version

library(openxlsx2)

liste_A033 <- openxlsx::read.xlsx("/commun/ARS_HAUTS_DE_FRANCE/_IMT2A/Balaye Pierre/R/CONSO_PROD_FILIERRES/Listes_actes_2026_racine_chir_car.xlsx", sheet = "Liste A-033")

(liste_A033
  %>% mutate(code = paste0(substr(acte,1,7),substr(acte, nchar(acte), nchar(acte))),
             phase = substr(acte, nchar(acte), nchar(acte)))
  -> actes_liste_A033)


((actes_liste_A033 
    %>%  select(code) 
    %>% distinct(code) 
    %>% pull()
)-> list_actes_retrait_chir_car)


(ACTE
  %>% filter(substr(acte,1,7) %in% list_actes_retrait_chir_car)
  %>% collect()
  %>% mutate(actes_A033 = 1)
  %>% select(acte, actes_A033, ident)
-> IDENT_A033
)


(FIXE_FILIÈRES_IMPAIR
  %>% left_join(IDENT_A033)
  %>% filter(!((ghm2 %like% "05C06%") & actes_A033 > 0))
  %>% filter(substr(ghm2, 1,5) %in% c("05C02","05C03","05C04","05C05",
                                      "05C07","05C08","05C09"))
  %>% select(ident)
  %>% distinct(ident)
  -> IDENT_CHIR_CARD)

maj_filière(IDENT_CHIR_CARD, "Chirurgie cardiaque")


###Ancienne version

(
  FIXE_FILIÈRES_IMPAIR
  %>% left_join(ACTE)
  %>% left_join(UM)
  %>% filter(
             substr(acte,1,4) %in% c("DDMA","DBKA","DBMA")
             | substr(acte,1,7) %in% c("DFCA006", "DGCA031", "DGCA008", "DGKA001",
                                       "DGCA015", "DGCA027", "DGKA014", "DGKA026", 
                                       "DGKA028", "DGKA025", "DGKA018", "DGKA011",
                                       "DGKA015", "DGKA003", "DGCA028",
                                       "DZFA004", "EQLA008", "EQKA002", "EQGA004",
                                       "EQLA004", "EQLA006", "DGFA002", "DGFA018",
                                       "DGFA017", "DGCA017", "DGCA027", "DGCA028",
                                       "DGKA001", "DGKA010", "DGKA011", "DGKA012",
                                       "DGKA014", "DGKA008", "DGKA007", "DGCA011",
                                       "DGKA003", "DGKA005", "DGAA006", "DFGA001", 
                                       "DFGA002", "DFMA001", "DFGA004", "DGKA015", 
                                       "DFFA003", "DFCA008", "DFCA010", "DFFA001", 
                                       "DFMA004", "DGAA004", "DGAA003", "DGCA006",
                                       "DGAA002", "DFMA008", "DFMA006", "DFMA010",
                                       "DFMA011", "DFMA012", "DGCA008", "DZEA003", 
                                       "DZSA001", "DZMA012", "DZSA900", "EPMA003",
                                       "EPMA002", "EPMA001", "DZMA011", "DZMA010",
                                       "DZMA005", "DZMA004", "DZMA006", "DZMA007",
                                       "DZMA009", "EQLA010", "GEFA013", "YYYY108", 
                                       "YYYY035", "YYYY118", "YYYY595", "ZZLF004", 
                                       "GFEA007", "GFEA006", "GFEA002", "GFEA001", 
                                       "GFEA003", "GFEA004", "GFEA005", "DZMA003",
                                       "DZMA002", "DGKA028", "DGKA027", "DGKA029",
                                       "DGKA268", "DGKA263", "DGKA026", "DGKA025",
                                       "DGKA021", "DGKA018", "DGKA022", "DGKA023", 
                                       "DGKA024", "DGKA698", "DGLA001", "DZEA001", 
                                       "DGSA003", "DZEA002", "DFCA007", "DZMA001",
                                       "DZEA004", "DGMA012", "DGMA011", "DGMA002",
                                       "DGMA002", "DGMA001", "DGMA005", "DGMA009",
                                       "DGMA010", "DGKA017", "DDMA029", "DASA013", 
                                       "DASA012", "DASA014", "DBEA001", "DBFA002", 
                                       "DBFA001", "DBLA001", "DBLA002", "DBLA003",
                                       "DASA011", "DASA010", "DAFA006", "DAFA005", 
                                       "DAFA007", "DAFA008", "DAFA010", "DAFA009", 
                                       "DAFA003", "DAFA002", "DAAA001", "AALF002", 
                                       "DAAA002", "DAAA003", "DAFA001", "DACA001", 
                                       "DAGA001", "DAGA002", "DASA004", "DASA003",
                                       "DASA006", "DASA007", "DASA009", "DASA008", 
                                       "DASA002", "DASA001", "DAMA900", "DAPA001", 
                                       "DAPA001", "DDSA001", "DFCA004", "DFAA004",
                                       "DEFA001", "DEFA002", "DFAA002", "DFAA003", 
                                       "DBPA006", "DBPA007", "DDAA002", "DDEA001",
                                       "DBPA004", "DBPA002", "DFCA006")
             | ghm2 %like% "05C02%" 
             | ghm2 %like% "05C03%" 
             | ghm2 %like% "05C06%" 
             | ghm2 %like% "05C07%"
             | ghm2 %like% "27C05"
        )
  %>% select(ident)
  %>% distinct()
  %>% mutate(filière = "Chirurgie cardiaque")
) -> IDENT_CHIR_CARDIAQUE
(
  FIXE_FILIÈRES_IMPAIR
  %>% rows_update(IDENT_CHIR_CARDIAQUE, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_PAIR)
)



(
  FIXE_FILIÈRES_PAIR
  %>% filter(filière %>% str_detect("Chirurgie cardiaque"))
  %>% count(filière, lib_gp)
  %>% collect()
  %>% arrange(n %>% desc)
) %>% pinf()

(
  FIXE_FILIÈRES_PAIR
  %>% filter(filière %>% str_detect("Chirurgie cardiaque"))
  %>% filter(str_detect(lib_gp, "Chirurgie des nouveau"))
  %>% count(filière, lib_gp, ghm2, dp, dr)
  %>% arrange(desc(n))
) %>% collect() %>% pinf()


(
  FIXE_FILIÈRES_PAIR
  %>% count(filière)
  %>% arrange(desc(n))
)

