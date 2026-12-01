(
  FIXE_FILIÈRES_IMPAIR
  %>% left_join(ACTE, by = join_by(ident == ident))
  %>% filter(dp %like% "N390%"| dr %like% "N390%"
             | between(dp_3char, "N10", "N13") | between(dr_3char, "N10", "N13")
             | between(dp_3char, "N20", "N23") | between(dr_3char, "N20", "N23")
             | between(dp_3char, "N30", "N39") | between(dr_3char, "N30", "N39")
             | between(dp_3char, "N40", "N51") | between(dr_3char, "N40", "N51")
             | between(dp_3char, "R30", "R39") | between(dr_3char, "R30", "R39")
             | substr(acte,1,7) %in% c("JCQE002","JCQE003","JCQE001","JCQE004",
                                       "JCFE002","JCFE003","JCGG001","JCNE002",
                                       "JCNE003","JCNE004","JCNE001","JCFE001",
                                       "JCGE002","JCGE006","JCGE001","JCGE005",
                                       "JCAE001","JBPE001",
                                       "JCNM002","JANM001","HMNM001","JDNM001",
                                       "HNNM001","JCNM001","JANM002",
                                       "JAGF002","JAGF001","JAGF003",
                                       "JGFA015","JGFA014","JGFA016","JGFE365",
                                       "JGFE631",
                                       "JDPE001","JDQE003","JDLE900","JGNE003",
                                       "JGFE004","JGFA016","JGFA015","JGFA014",
                                       "JCGH004","JCAH001",
                                       "JHFA017","EGSA002","JHFA014","JHFA013",
                                       "JHFA012","JHJA001","JHMA005","JHSA001",
                                       "JHFA010","JHFA019","JHBA001","JHCA005",
                                       "JEMA006","JEFA008","JHFA004","JHCA006",
                                       "JHCA002","JHEA004","JHDA001",
                                       "JHEA002","JHFA002","JHEA001",
                                       "JELA002","JELA001","JELA001","JEKA010",
                                       "JELA003","JEKA007","JEKA008","JELA004",
                                       "JEGA004","JEKA002","JEGA002",
                                       "JELB003")
             & (((!between(dp_3char, "C60", "C68")) & is.na(dr)) 
                | ((!between(dp_3char, "C60", "C68")) & !(is.na(dr)))
                | ((!dp %like% "D090%") & is.na(dr)) 
                | ((!dp %like% "D090%") & !(is.na(dr)))
                | ((!dp %like% "A41%") & is.na(dr)) 
                | ((!dp %like% "A41%") & !(is.na(dr)))
                | ((!between(dr_3char, "C60", "C68")))
                | ((!between(dr_3char, "D090", "D090")))
             )
  )
  
  
  %>% select(ident)
  %>% distinct()
  %>% mutate(filière = "Urologie")
) -> IDENT_UROLOGIE

(
  FIXE_FILIÈRES_IMPAIR
  %>% rows_update(IDENT_UROLOGIE, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_PAIR)
)


(
  FIXE_FILIÈRES_PAIR
  %>% filter(filière %>% str_detect("Urologie"))
  %>% count(filière, lib_gp)
  %>% collect()
  %>% arrange(n %>% desc)
) %>% pinf()

(
  FIXE_FILIÈRES_PAIR
  %>% filter(filière %>% str_detect("Urologie"))
  #  %>% filter(str_detect(lib_gp, "Neuro"))
  %>% count(filière, lib_gp, ghm2, dp, dr)
  %>% arrange(desc(n))
) %>% collect() #%>% pinf()


(
  FIXE_FILIÈRES_PAIR
  %>% count(filière)
  %>% arrange(desc(n)))



