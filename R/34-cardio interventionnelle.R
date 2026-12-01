###Nouvelle version
library(openxlsx2)
library(pRatihque)
library(tidyverse)
conn <- connection_database()
FIXE <- atihble(conn, "PRD_VUE_MCO_2025.fixe")
DIAG <- atihble(conn, "PRD_VUE_MCO_2025.diag")
ACTE <- atihble(conn, "PRD_VUE_MCO_2025.acte")
UM <- atihble(conn, "PRD_VUE_MCO_2025.um")

liste_all_card_inter <- openxlsx::read.xlsx("/commun/ARS_HAUTS_DE_FRANCE/_IMT2A/Balaye Pierre/R/CONSO_PROD_FILIERRES/Listes_actes_2026_racine_chir_car.xlsx", sheet = "liste_all")

(
  liste_all_card_inter
  %>% mutate(Code_7char = substr(Code,1,7),
             Lib_Gestes_Card_Inter = substr(Lib_Gestes, 1, 10),
             mention = if_else(axe1 == "mention A (avec DEQA001)", "mention A", axe1),
             Geste = if_else(substr(Geste,1,4)=="ryth", "Rythmologie interventionnelle", Geste),
             seuil = substr(axe2, 1,19))
  %>% filter(Lib_Gestes_Card_Inter == "[CARD ITV]" & substr(En_cours, 1, 1) == "x")
  %>% rename(acte7 = Code_7char, modalite = Lib_Gestes)
  %>% select(acte7, Geste, mention, seuil)
  %>% distinct(acte7, Geste, mention, seuil)
  %>% collect()

  -> actes_liste_card_inter)

((
  ACTE
  %>% mutate(acte7 = substr(acte,1,7))
  %>% filter(acte_activ == "1")
  %>% inner_join(UM, by = join_by(ident == ident, rum == rum), copy = T)
  %>% inner_join(actes_liste_card_inter, by = join_by(acte7 == acte7), keep = T, 
                 copy = T)
) -> ACTES_CI_DETAIL)



((
  FIXE#_FILIÈRES_IMPAIR
  %>% filter(substr(finess, 1,2) %in% c("02","59","60","62","80"))
  %>% filter(is.na(typ_sej)|typ_sej == "A")
  %>% mutate(pediatrie = if_else(age>17, "N", "O"))
  %>% inner_join(ACTES_CI_DETAIL)
  %>% group_by(finess, finessgeo, pediatrie,Geste, mention, seuil)
  %>% summarise(n = sum(acte_nbfois))
) -> DATA_CI)

((
  DATA_CI
  %>% ungroup()
  %>% group_by(Geste, mention)
  %>% summarise(n = sum(n))
))


## voir si on conserve :

((
  DIAG
  %>% filter(substr(diag,1,4) %in% c("Q251","Q210","Q211","Q203","Q201","Q205",
                                     "Q208","Q213","Q251","Q234","Q893","Q204",
                                     "Q262","Q263","Q268","Q212","Q213","Q214",
                                     "Q218","Q219","Q224","Q226","Q228","Q229",
                                     "Q232","Q233","Q234","Q238","Q225","Q254",
                                     "Q200","Q224","Q220")) 
  %>% select(ident) 
  %>% mutate(top_diag_cardio = "1")
  %>% distinct() 
  %>% collect()
) -> TOP_DIAG_CARDIO)


((
  ACTE
  %>% filter(substr(acte,1,7) %in% actes_liste_card_inter)
  %>% mutate(acte7 = substr(acte,1,7))
  %>% inner_join(actes_liste_card_inter_Geste_axe1, by =join_by(acte7 == Code_7char)
                 , copy = T)
  %>% filter(acte_activ == "1")
  %>% select(ident, Geste, axe1)
  %>% distinct()
  %>% collect()
  %>% mutate(top_actes_cardio = "1"))
  -> IDENT_ACTES_CARDIO)


((
 FIXE#_FILIÈRES_IMPAIR
 %>% filter(substr(finess, 1,2) %in% c("02","59","60","62","80"))
 #%>% left_join(TOP_DIAG_CARDIO, copy = T)
 %>% left_join(IDENT_ACTES_CARDIO, copy = T)
 %>% left_join(TOP_DIAG_CARDIO, copy = T)
 # %>% mutate(top = if_else(top_actes_cardio = 1 & top_diag_cardio = 1, "Card Interv", T))
 %>% filter(top_actes_cardio == "1")# & top_diag_cardio == "1") ## ?? axe 5 
 %>% select(ident, Geste, axe1)
 %>% distinct(ident, Geste, axe1)
) -> IDENT_CARD_INTERV)

((IDENT_CARD_INTERV %>% group_by(Geste, axe1) %>% summarise(n= n_distinct(ident))) -> DETAIL)

((DETAIL %>% summarise(som = sum(n))))

maj_filière(IDENT_CARD_INTERV, "Cardiologie Interventionnelle")

###Ancienne version

(
  FIXE_FILIÈRES_IMPAIR
  %>% inner_join(ACTE)
  %>% filter(
    substr(acte, 1, 7) %in% c("DBLF001", "DBLA004","DDAA002","EEAA002",
                              "EDAA002","DFAA002","DFAA004","DFAA003",
                              "EZCA004",
                              "DZBF800","DDAF009","DDNF240","DDNF775",
                              "DDAF008","DDAF007","DDAF003","DDAF004",
                              "DDAF006","DDPF002",
                              "DASF004","DASF074","DASF005",
                              "DBAF002","DBAF005"
                              
    )
    | substr(acte, 1, 4) %in% c("DDAF", "DGAA")
    
  )
  # TAVI sans chir. card. ouverte
  %>% select(ident)
  %>% distinct(ident)
  %>% mutate(filière = "Cardio. Inter.")
) -> IDENT_CARDIO_INTER

(
  FIXE_FILIÈRES_IMPAIR
  %>% rows_update(IDENT_CARDIO_INTER, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_PAIR)
)


(
  FIXE_FILIÈRES_PAIR
  %>% filter(filière %>% str_detect("Cardio. Inter."))
  %>% count(filière, lib_gp)
  %>% collect()
  %>% arrange(n %>% desc)
) %>% pinf()

(
  FIXE_FILIÈRES_PAIR
  %>% filter(filière %>% str_detect("Cardio. Inter."))
  %>% filter(str_detect(lib_gp, "Neurologie"))
  %>% count(filière, lib_gp, ghm2, dp, dr)
  %>% arrange(desc(n))
) %>% collect() %>% pinf()


(
  FIXE_FILIÈRES_PAIR
  %>% count(filière)
  %>% arrange(desc(n)))
  






