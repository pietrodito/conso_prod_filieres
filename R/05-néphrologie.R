(
  DIAG
  %>% filter((typ_diag > 2 & (diag %like% "N184%"))
              | (typ_diag > 2 & (diag %like% "N185%")))
  %>% select(ident)
  %>% distinct(ident)
  %>% inner_join(FIXE_FILIÈRES_PAIR)
  %>% filter(dp %like% "E875%"
            | dr %like% "E875%")
  %>% select(ident)
  %>% distinct(ident)) -> IDENT_HYPERKAL_IRC

(
  FIXE_FILIÈRES_PAIR
  %>% inner_join(ACTE)
  %>% filter(
    substr(acte, 1, 7) %in% c("EMMA001", "EZMA003","EZMA001","EZMA002",
                              "EZMA004","EPCA001","EASF005","EASF015",
                              "EASF006","ELSF001","EZQM001","EBSF001",
                              "EACA006","EZSM001","EMSA002","EKSA002",
                              "EMSA001","EKSA001","EASF009","EACA005",
                              "DFSF002","DFSA002","DGSA002","EACA001",
                              "HPLB004","HPLC035","HPLA005","HPKC014",
                              "HPKA002",
                              "JAHB001","JAHC001","JAHJ004","JAHH001",
                              "JAHJ005","JAHJ002","JAHJ006","JAHA001",
                              "JAHJ007","JAHH002",
                              "JVJB002","JVJB001","YYYY007","HPPP002",
                              "HPGA001","HGPC005","HPJP001","HPKC014",
                              "HPKB001","JVRP007","HPKA002","HPLB004",
                              "JVRP008","HPPA004","HPLA005","HPLC035",
                              "JVQF001","JVQF007","JVQP009","HPMP002"
    )
    | between(dp_3char, "N00", "N08") | between(dr_3char, "N00", "N08")
    | between(dp_3char, "N17", "N19") | between(dr_3char, "N17", "N19")
    | between(dp_3char, "N25", "N29") | between(dr_3char, "N25", "N29")
    | dp %like% "I12%" | dr %like% "I12%"
    | dp %like% "I131%" | dr %like% "I131%"
    | dp %like% "T824%" | dr %like% "T824%"
    | dp %like% "T828%" | dr %like% "T828%"
    | dp %like% "T861%" | dr %like% "T861%"
    | ghm2 %like% "27C06%"
  )
  %>% select(ident)
  %>% union(IDENT_HYPERKAL_IRC)
  %>% distinct(ident)
  %>% mutate(filière = "Néphro.")
) -> IDENT_NEPHRO

(
  FIXE_FILIÈRES_PAIR
  %>% rows_update(IDENT_NEPHRO, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_IMPAIR)
)
