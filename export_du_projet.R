library(zip)


# effacer les données dans le répertoire data du rapport
(
  "Rapport PowerBI/data"
  %>% list.files(full.names = T)
  %>% file.remove()
)

file.copy("out/mois_extrapolation_dernière_année.xlsx",
          "Rapport PowerBI/data/")


# produire fausse données pour rapport exporté fonctionnel
source("Rapport PowerBI/production_jeu_de_données_test_rapport.R")


tous_fichiers <- list.files(all.files = TRUE,
                            recursive = TRUE,
                            no.. = TRUE)

motif_exclusion <-
  "^(R/archives|\\.git|\\.Rhistory|\\.Rproj\\.user)(/|$)|(^|/)out/"

(fichiers_filtres <- tous_fichiers[!grepl(motif_exclusion, tous_fichiers)])



zip::zip(zipfile = "../CONSO_PROD_FILIÈRES.zip", files = fichiers_filtres)
