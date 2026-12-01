(
  FIXE_FILIÈRES_IMPAIR
  %>% left_join(ACTE)
  %>% filter(dp %like% "G560%" | dr %like% "G560%"
             | dp %like% "M720%" | dr %like% "M720%"
             | dp %like% "Z470%" | dr %like% "Z470%"
             | between(dp_3char, "M15", "M25") | between(dr_3char, "M15", "M25")
             | between(dp_3char, "M65", "M77") | between(dr_3char, "M65", "M77")
             | between(dp_3char, "T840", "T844") | between(dr_3char, "T840", "T844")
             | substr(acte, 1 ,6) %in% c("NEKA01","NEKA02")
             | substr(acte, 1, 7) %in% c("MJPC800","NFQC001",
                                       "NEQC001","MFQC001","NGQC001","MGQC001",
                                       "MEQC002","NFMC001","NFMC002","MEFC001",
                                       "NFJC001","NFFC003","NFFC004","NFMC003",
                                       "NFJC002","MEJC001","NGJC002","NFPC002",
                                       "NFFC002","NGDC001","NGJC001","NFPC001",
                                       "NFMC004","NFMC005","NFPA003","NGPC001",
                                       "MFJC001","MGFC003","MGJC001","MGFC002",
                                       "MGFC001","NEJC001","NEFC001","NDDC001",
                                       "NCCC001","MJFC001","MJEC002","MJEC001",
                                       "MFPC001","MFFC001","MEMC001","MEMC002",
                                       "NFEC001","NFEC002","NFFA005","MEMC003",
                                       "MEMC004","NFCC002","NFCC001","NFDC001",
                                       "MEPC001","MEMC005","NFFC001","MEFC002",
                                       "PACC001",
                                       "NDPA002","NDPA013","PAPA003","PAPA001",
                                       "NDPA010","MZPA002","NHPA006","NFPA004",
                                       "NZMA002","NHFA001","NDCA003","NDEP001",
                                       "NDAA001","NDCB002",
                                       "MJFA008","MHFA002")
  | substr(acte,1,4) %in% c("NFMC","NFMA","NEMA","NGMA","MEKA","NEKA","LBPA",
                            "NCPA","NAPA","MDPA","NBPA","LEPA","LDPA","LFPA",
                            "NJPA","LAPA"))
  %>% select(ident)
  %>% distinct()
  %>% mutate(filière = "Orthopédie")
) -> IDENT_RHUMATO_INF
(
  FIXE_FILIÈRES_IMPAIR
  %>% rows_update(IDENT_RHUMATO_INF, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_PAIR)
)



(
  FIXE_FILIÈRES_PAIR
  %>% filter(filière %>% str_detect("Orthop."))
  %>% count(filière, lib_gp)
  %>% collect()
  %>% arrange(n %>% desc)
) %>% pinf()

(
  FIXE_FILIÈRES_PAIR
  %>% filter(filière %>% str_detect("Orthop."))
  %>% filter(str_detect(lib_gp, "ORL"))
  %>% count(filière, lib_gp, ghm2, dp, dr, ident)
  %>% arrange(desc(n))
) %>% collect() %>% pinf()


(
  FIXE_FILIÈRES_PAIR
  %>% count(filière)
  %>% arrange(desc(n))
)


((ACTE
  %>% filter(ident == "0ae0em")))
