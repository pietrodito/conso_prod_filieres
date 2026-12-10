library(atihdf)
library(tidyverse)
library(dbplyr)
library(readxl)
library(glue)

teradata()

maj_filière <- function(IDENT_FILIÈRE, filière) {

  (
    IDENT_FILIÈRE
    %>% mutate(filière = {{ filière }})
    %>% table_temporaire("MAJ_FILIÈRE", indexes = list("ident"))
  )

  rows_update_teradata(FIXE_FILIÈRES, MAJ_FILIÈRE)

  supprimer_table_teradata("MAJ_FILIÈRE")
}

