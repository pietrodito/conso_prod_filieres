####Nouvelle version

library(openxlsx2)

liste_obésité <- openxlsx::read.xlsx("/commun/ARS_HAUTS_DE_FRANCE/_IMT2A/Balaye Pierre/R/CONSO_PROD_FILIERRES/Listes_actes_2026_racine_chir_car.xlsx", sheet = "liste_all")

(liste_obésité
  %>% mutate(code = substr(Code,1,7),
             phase = substr(Code, nchar(Code), nchar(Code)))
  %>% filter(substr(Lib_Gestes,1,9) == "[CHIR BAR")
  -> actes_liste_obésité)


((actes_liste_obésité
  %>%  select(code) 
  %>% distinct(code) 
  %>% pull()
)-> list_actes_obésité)


(ACTE
  %>% filter(substr(acte,1,7) %in% list_actes_obésité & acte_activ == "1")
  %>% collect()
  %>% mutate(actes_obésité = 1)
  %>% select(acte, actes_obésité, ident, acte_nbfois)
  %>% distinct(ident)
  -> IDENT_ACTES_OBESITE
)


((FIXE_FILIÈRES_IMPAIR
  %>% inner_join(IDENT_ACTES_OBESITE, copy = T)
  %>% select(ident)
  %>% distinct(ident)
) -> IDENT_OBESITE)


maj_filière(IDENT_OBESITE, "Obésité")

###Ancienne version


(
  FIXE_FILIÈRES_IMPAIR
  %>% inner_join(DIAG)
  %>% filter(typ_diag > 2  & diag %like% "Z988%")
  %>% filter((dp %like% "K91%" | dp %like% "K91%")
             | (dp %like% "K95%" | dp %like% "K95%")
             | (dp %like% "T81%" | dp %like% "T81%")
             | (dp %like% "T855%" | dp %like% "T855%")
  )
  %>% distinct(ident)
  %>% select(ident)
) -> IDENT_COMPLIC_OBESITE


(
  FIXE_FILIÈRES_IMPAIR
  %>% select(ident)
  %>% union(IDENT_COMPLIC_OBESITE)
  %>% inner_join(FIXE_FILIÈRES_IMPAIR)
  %>% filter(dp %like% "E661%" | dr %like% "E661%"
             | dp %like% "E662%" | dr %like% "E662%"
             | ghm2 %like% "10C09%"
             | ghm2 %like% "10C10%"
             | ghm2 %like% "10M09%")
  %>% select(ident)
  %>% distinct(ident)
  %>% mutate(filière = "Obésité")
) -> IDENT_OBESITE
(
  FIXE_FILIÈRES_IMPAIR
  %>% rows_update(IDENT_OBESITE, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_PAIR)
)



(
  FIXE_FILIÈRES_PAIR
  %>% filter(filière %>% str_detect("Obésité"))
  %>% count(filière, lib_gp)
  %>% collect()
  %>% arrange(n %>% desc)
) %>% pinf()

(
  FIXE_FILIÈRES_PAIR
  %>% filter(filière %>% str_detect("Obésité"))
  %>% filter(str_detect(lib_gp, "Méd"))
  %>% count(filière, lib_gp, ghm2, dp, dr)
  %>% arrange(desc(n))
) %>% collect() %>% pinf()


(
  FIXE_FILIÈRES_PAIR
  %>% count(filière)
  %>% arrange(desc(n))
)

