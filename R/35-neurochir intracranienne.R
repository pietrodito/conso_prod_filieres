####Nouvelle version

library(openxlsx2)

liste_neurochir <- openxlsx::read.xlsx("/commun/ARS_HAUTS_DE_FRANCE/_IMT2A/Balaye Pierre/R/CONSO_PROD_FILIERRES/Listes_actes_2026_racine_chir_car.xlsx", sheet = "liste_all")

(liste_neurochir
  %>% mutate(code = substr(Code,1,7),
             phase = substr(Code, nchar(Code), nchar(Code)))
  %>% filter(substr(Lib_Gestes,1,10) == "[NEUROCHIR"
             | substr(Lib_Gestes,1,9) == "[NEURORAD")
  -> actes_liste_neurochir_neurorad)


((actes_liste_neurochir_neurorad
  %>%  select(code) 
  %>% distinct(code) 
  %>% pull()
)-> list_actes_neuro_chir_neurorad)


(ACTE
  %>% filter(substr(acte,1,7) %in% list_actes_neuro_chir_neurorad & acte_activ == "1")
  %>% collect()
  %>% mutate(actes_neurochir_neurorad = 1)
  %>% select(acte, actes_neurochir_neurorad, ident)
  %>% distinct(ident)
  -> IDENT_ACTES_NEUROCHIR_NEURORAD
)


((FIXE_FILIÈRES_PAIR
  %>% inner_join(IDENT_ACTES_NEUROCHIR_NEURORAD, copy = T)
  %>% select(ident)
  %>% distinct(ident)
) -> IDENT_NEURO_CHIR_NEURORAD)

maj_filière(IDENT_NEURO_CHIR_NEURORAD, "Neurochirurgie Neuroradio")

###Ancienne version


(
  FIXE_FILIÈRES_PAIR
  %>% left_join(ACTE, by = join_by(ident == ident))
  %>% filter(ghm2 %like% "01C%")
  %>% filter((!ghm2 %like% "01C03%")
             &(!ghm2 %like% "01C04%")
             &(!ghm2 %like% "01C05%")
             &(!ghm2 %like% "01C011%")
             &(!ghm2 %like% "01C012%"))
  # ici, tout le chapitre 01 - Système nerveux central voir pour la sélection
  # IA propose indépendamment d'autres codes
  %>% filter(substr(acte,1,4) %in% c("AALA","AALB",
                                       "AAQM","AAQN","AAQP","ABGA","ABHB",
                                       "ABLB","ABML","ABQL","ABQP","ACHA",
                                       "ACHB","ACHH","ACHJ","ACQC","ACQH",
                                       "ACQJ","ACQK","ACQL","ADLH","ADQP",
                                       "AEQH","AEQM","AFHB","AFLB","AFQH",
                                       "AGLB","AHHA","AHHB","AHLB","AHLH",
                                       "AHQB","AHQD","AHQP","AHRP","AJLB",
                                       "AJLH","AJLJ","AJQP","ALQP","AMQP",
                                       "ANLB","ANQP","AZQP","AZQX","BLQP",
                                       "CDQP","CEQP","ZFQP",
                                       "AAFA","AAJA","AAJH","AANB","AAPA",
                                       "ABCA","ABCB","ABCC","ABFA","ABFC",
                                       "ABGA","ABJA","ABJB","ABJC","ABLA",
                                       "ABLB","ABMA","ABSA","ACFA",
                                       "ABGA","ABMA","ABMP","AEFA","AEJA",
                                       "AENA","AEPA","AEPB","AFCA","AFFA",
                                       "AFGA","AFJA","AFJB","AFKB","AFLA",
                                       "AFLB","AFLH","AFPA","AFSA","AHFA",
                                       "AHPA","QZKA","QZMP",
                                       "AAGA","AAGB","AAKA","AALA","AALB",
                                       "AAMP","AEGA","AEGB","AEKA","AELA",
                                       "AELB","AEMP","AZGA","AZMP",
                                       "ACPA","ADCA","ADEA","ADFA","ADGA",
                                       "ADKA","ADLA","ADLB","ADNB","ADNH",
                                       "ADPA","ADPC","AHCA","AHEA","AHFA",
                                       "AHGA","AHGB","AHGC","AHKA","AHLA",
                                       "AHLB","AHLC","AHLH","AHNB","AHNH",
                                       "AHPA","AHPC","KFFA",
                                       "AJFA","AJFC","AJLF","AJLH","AJLJ",
                                       "AJNA","AJNC","AJNF","AJNH","AJNJ",
                                       "ANLB","ANLP","ANMP","ANRP","AZRP"
               ))
  %>% select(ident)
  %>% distinct()
  %>% mutate(filière = "Neurochirurgie")
) -> IDENT_NEUROCHIR

(
  FIXE_FILIÈRES_PAIR
  %>% rows_update(IDENT_NEUROCHIR, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_IMPAIR)
)



  