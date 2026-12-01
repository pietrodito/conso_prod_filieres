###Nouvelle version

library(openxlsx2)

liste_cancer <- openxlsx::read.xlsx("/commun/ARS_HAUTS_DE_FRANCE/_IMT2A/Balaye Pierre/R/CONSO_PROD_FILIERRES/Listes_actes_2026_racine_chir_car.xlsx", sheet = "Cancer")

(liste_cancer
  -> diag_liste_cancer)


((diag_liste_cancer 
  %>% select(Code) 
  %>% distinct(Code) 
  %>% pull()
)-> list_diag_cancer)


(DIAG
  %>% filter(diag %in% list_diag_cancer) 
  ## typ_diag > 2 ? 8 080 222 séjours avec diag de cancer (liste INCA) 
  ## sur France entière sans filtre sur typ_diag
  %>% collect()
  %>% mutate(diag_cancer = 1)
  %>% select(ident, diag_cancer)
  %>% distinct(ident, diag_cancer)
  -> IDENT_DIAG_CANCER
)


(FIXE#_FILIÈRES_PAIR
  %>% left_join(IDENT_DIAG_CANCER, copy = T)
  %>% filter(substr(finess, 1, 2) %in% c("02", "59", "60", "62", "80"))
  %>% select(ident, diag_cancer)
  %>% distinct(ident, diag_cancer)
  -> IDENT_CANCER)

((IDENT_CANCER 
  %>% filter(diag_cancer > 0) 
  %>% summarise(n = n_distinct(ident))))

maj_filière(IDENT_CANCER, "Cancer")

library(pRatihque)
library(tidyverse)
conn <- connection_database()
DIAG <- atihble(conn, "PRD_VUE_MCO_2025.diag")
FIXE <- atihble(conn, "PRD_VUE_MCO_2025.fixe")


###Anciene version
((
  FIXE_FILIÈRES_PAIR
  %>% inner_join(DIAG)
  %>% filter(typ_diag > 2 & 
               ((between(substr(diag,1,3),"C00","C80")
                 | diag %like% "Y43%")))
  %>% filter(dp %like% "D70%"
             | dp %like% "D611%"
             | dp %like% "R50%"
             | dp %like% "T451%"
             | between(dp_3char,"T80","T88"))
  %>% select(ident)
) -> IDENT_COMPLIC_CANCER)


((
  FIXE_FILIÈRES_PAIR
  %>% inner_join(DIAG)
  %>% filter(typ_diag > 1 & 
               ((between(substr(diag,1,3),"C00","C80")
                 )))
  %>% filter(dp %like% "Z510%"
             | dp %like% "Z511%"
             | dp %like% "Z512")
  %>% select(ident)
) -> IDENT_RADIO_CHIMIO_CANCER)


(
  FIXE_FILIÈRES_PAIR
  %>% filter( between(dp_3char, "C00", "C80") | between(dr_3char, "C00", "C80")
    | between(dp_3char, "D00", "D09") | between(dr_3char, "D00", "D09")
    | dp %like% "C97%" | dr %like% "C97%"
  )
  %>% select(ident)
  %>% union(IDENT_COMPLIC_CANCER)
  %>% union(IDENT_RADIO_CHIMIO_CANCER)
  %>% distinct(ident)
  %>% mutate(filière = "Cancéro.")
) -> IDENT_CANCERO

(
  FIXE_FILIÈRES_PAIR
  %>% rows_update(IDENT_CANCERO, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_IMPAIR)
)


(
  FIXE_FILIÈRES_IMPAIR
  %>% filter(filière %>% str_detect("Cancéro."))
  %>% count(filière, lib_gp)
  %>% collect()
  %>% arrange(n %>% desc)
) %>% pinf()

(
  FIXE_FILIÈRES_IMPAIR
  %>% filter(filière %>% str_detect("Cancéro."))
  %>% filter(str_detect(lib_gp, "Douleur"))
  %>% count(filière, lib_gp, ghm2, dp, dr)
  %>% arrange(desc(n))
) %>% collect() %>% pinf()


(
  FIXE_FILIÈRES_IMPAIR
  %>% count(filière)
  %>% arrange(desc(n)))



