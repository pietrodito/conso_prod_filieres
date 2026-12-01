(
  FIXE_FILIÈRES_PAIR
  %>% inner_join(ACTE)
  %>% filter((
    between(dp_3char, "M40", "M43") | between(dr_3char, "M40", "M43")
    | between(dp_3char, "M47", "M48") | between(dr_3char, "M47", "M48")
    | between(dp_3char, "M50", "M51") | between(dr_3char, "M50", "M51")
    | between(dp_3char, "M53", "M54") | between(dr_3char, "M53", "M54")
    | dp %like% "M485%" | dr %like% "M485%"    
    | dp %like% "M80%" | dr %like% "M80%"    # à préciser ?
  )
  | (substr(acte, 1, 7) %in% c("LBFA013", "LEPA009","LEPA007","LFPA003",
                               "LEPA006","LFPA001","LFPA002","LEPA008",
                               "LEPA005","LDPA008","LDPA009","LEPA002",
                               "LEPA001","LEPA003","LEPA004",
                               "LHFA019","LHFA016","LHFA024",
                               "LFDA004","LHDA002","MHDA003","NFDA002",
                               "MHDA002","NHDA011","NHDA004","MGDA002",
                               "MEDA001","MHDA004","NHDA009","MGDA001",
                               "MFDA001","NEDA001","NGDC001","NGDA002",
                               "NHDA008","NHDA006","NHDA007","NHDA001",
                               "NFDA003","NEDA003","MHDA001","NHDA005",
                               "MHDA005","NHDA002","NHDA010","NGDA001",
                               "NHDA003","LFDA012","LFDA009","LFDA010",
                               "LFDA013","LFDA002","LFDA014","LFDA008",
                               "LFDA011","NGDA003","LFDA005","LFDA003",
                               "LHDA001","LFDA001","LGDA001","LFDA007",
                               "LFDA006","LDDA001","NFGA001","LFCC001",
                               "NGGA002","NDFA001","NEKA013","MDFA006",
                               "MDFA003","NHMA002","LECC001","LHMA003",
                               "LDFA007","LFMA001","LHMA006","LHMA004",
                               "LHMA011","LHMA015","LFFA010","MJFA013",
                               "MEMA003","NEKA019","MFMA001","MJFA016",
                               "LDFA008","MGMA002","LEMA004","LEFA011",
                               "LEMA002","LDPA007","LFCA005","LEMA001",
                               "MJPA003","LEPA009","LHMA013","MCPA005",
                               "LEPA002","NEMA019","LEPA006","LHMA014",
                               "LDCA011","LEMA003","LFFA007","NFMA013",
                               "NGMA001","LFPA003","LFPA001","LDPA008",
                               "LEPA007","LHFA003","LDPA009","LEPA004",
                               "NJPA008","NJPA004","NJPA031","LEPA005",
                               "LEPA008","LFPA002","LEPA003","NJPA033",
                               "NBPA008","LECA006","LEPA001","NBPA015",
                               "NCPA004",
                               "LHKA900","LDKA900","LDKA426",
                               "LHMH002","LHMH003","LHMH001","LHMH005",
                               "LHMH006","LHMH004","LHMH027","LHMH454",
                               "LHMH228","LHMH140",
                               "GGLC001","AJLJ002"))

  )

  %>% select(ident)
  %>% distinct(ident)
  %>% mutate(filière = "Rachis")
) -> IDENT_RACHIS

(
  FIXE_FILIÈRES_PAIR
  %>% rows_update(IDENT_RACHIS, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_IMPAIR)
)


(
  FIXE_FILIÈRES_IMPAIR
  %>% filter(filière %>% str_detect("Rachis"))
  %>% count(filière, lib_gp)
  %>% collect()
  %>% arrange(n %>% desc)
) %>% pinf()

(
  FIXE_FILIÈRES_IMPAIR
  %>% filter(filière %>% str_detect("Rachis"))
  %>% filter(str_detect(lib_gp, "Chirurgie"))
  %>% count(filière, lib_gp, ghm2, dp, dr)
  %>% arrange(desc(n))
) %>% collect() %>% pinf()


(
  FIXE_FILIÈRES_IMPAIR
  %>% count(filière)
  %>% arrange(desc(n)))

