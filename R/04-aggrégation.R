((
  FIXE_FILIÈRES
  %>% count(Année, finess, ght_finess, ght_codegeo, age, PIE,
            nb_sejours, type_hospitalisation, lib_cas, lib_gp, filière)
  %>% collect()
  %>% mutate(n = (n * nb_sejours * 12 / filtre_mois %>% floor) %>% as.integer)
  %>% select(-nb_sejours)
) -> Données_réelles)

(
  Données_réelles
  %>% write_csv("out/filières_GHT_{year}.csv" %>% glue)
)



