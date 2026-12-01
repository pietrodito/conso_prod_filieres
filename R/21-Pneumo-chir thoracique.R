(
  FIXE_FILIÈRES_PAIR
  %>% left_join(ACTE, by = join_by(ident == ident))
  %>% filter(
    dp %like% "J84%" | dr %like% "J84%"
    | dp %like% "J98%" | dr %like% "J98%"
    | dp %like% "D86%" | dr %like% "D86%"
    | dp %like% "E84%" | dr %like% "E84%" 
    | dp %like% "R91%"
    | between(dp_3char, "J90", "J94") | between(dr_3char, "J90", "J94")
    | between(dp_3char, "J60", "J70") | between(dr_3char, "J60", "J70")
    
  
  # Actes de chirurgie thoracique :
  | #OR 
  ## (substr(acte,1,4) %in% c("GFFC","GFFD","GFFE","GFGA","GFGA","GFGB",
  ##                          "GFKA","GFKB","GFEA","GFEB","GFMA","GFMB",
  ##                          "GGPA")
  ## | #OR
  substr(acte,1,7) %in% c(
    #"GFFA024","GFFA001","GFFC015","GFFD001",
    #"GFFE002","GFGA004","GFGA006","GFGA008",
    #"GFHB001","GFKA007","AHPA005",
    #"GFFA029","GFFA021","GFFA017",
    
    "GFFC002","GFFA017","GFFA021","GFFA029","GFFA009",
    "GFFA013","GFFA026","GFFA004","GFFA027","GFFA016",
    "GFFA006","GFFA022","GFFA008","GFFA030","GFFA033",
    "GFFA018","GFFA023","GFFA010","GFFA031","GFFA015",
    "GFFA034","GFFA012","GFFA024","GFFA011","GFFA001",
    "GFFA025","GFFA028","GFFA002","GFFA019","GGLC001",
    "GGNC001","GGNA001","GGPA001","GGPA002","GFFC005",
    "GHFA001","GHFA002","GHFA004","GHFA003","GHJA001",
    "GHJA002","GENE008","GENE006","GENE005","GENE004",
    "GENE002","GENE003","GEFE001","GEFE002","GELE008",
    "GELE006","GEQJ237"
  ))
  %>% select(ident)
  %>% distinct(ident)
  %>% mutate(filière = "Pneumo. chir. thoracique")
) -> IDENT_PNEUMO_CHIR_THORACIQUE

(
  FIXE_FILIÈRES_PAIR
  %>% rows_update(IDENT_PNEUMO_CHIR_THORACIQUE, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_IMPAIR)
)



