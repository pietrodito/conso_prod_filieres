library(zip)


efface_données_rapport <- function() {
  (
    "Rapport PowerBI/data"
    %>% list.files(full.names = T)
    %>% file.remove()
  )
}

efface_données_rapport()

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

stop("Vous devez mettre à jour le Rapport !")

zip::zip(zipfile = "../CONSO_PROD_FILIÈRES.zip", files = fichiers_filtres)


efface_données_rapport()
(
  "out/"
    %>% list.files(full.names = T)
    %>% file.copy(to = "Rapport PowerBI/data/", overwrite = T)
)
