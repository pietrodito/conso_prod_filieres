(
  FIXE_FILIÈRES_IMPAIR
  %>% inner_join(ACTE)
  %>% filter( between(dp_3char, "K20", "K31") | between(dr_3char, "K20", "K31")
              | between(dp_3char, "K50", "K52") | between(dr_3char, "K50", "K52")
              | between(dp_3char, "K55", "K64") | between(dr_3char, "K55", "K64")
              | between(dp_3char, "K90", "K93") | between(dr_3char, "K90", "K93")
              | between(dp_3char, "R10", "R19") | between(dr_3char, "R10", "R19")
              | between(dp_3char, "A00", "A09") | between(dr_3char, "A00", "A09")
              | between(dp_3char, "D12", "D13") | between(dr_3char, "D12", "D13")
              | substr(acte,1,7) %in% c("HLSA001","HESE001","HLSC012","EZSA002",
                                        "HESE002","GASE002","HHSE001","HKSD001",
                                        "HGSE002","HHSE003","HJSD001","HGSE004",
                                        "HASD003","FASD001","HGSE001","EBSA011",
                                        "HHSE002","GASE001","HBSD001","EZSA004",
                                        "HHSE004","HGSE003","FFSA001",
                                        "ZBSA001",
                                        "FFSC272","LBLD006","LBLD003",
                                        "HEAE002","HEAE001","HCAE201","HCAE192",
                                        "HHAE001","HDFE003","EZPF004","HDFE001",
                                        "GEFE002","GEFE001","GDFE012","GDFE016",
                                        "HHFE006","HEFE003",
                                        "HEKE001","HELE002","HEGE003","HMLE003",
                                        "HMLH002","HZMP002","HNLE001","HMLH001",
                                        "HMLH003","HMLC001","HMLA001","HGGE001",
                                        "HGKE001","HGLE001","HELH002","HELH001",
                                        "HEKE001","HELE002","HHGE010","HHLE005",
                                        "HMJH001","HMJH005","HMKE001","HMJE127",
                                        "HMGH003","HHLH001","HMGE001","HMGH002")
##              & (((!dp %like% "C%") & is.na(dr)) #?? pivot non tumoral malin
##                 | ((!dp %like% "C%") & !(is.na(dr))))
  )
##%>%  filter((!dr %like% "C%") | !(is.na(dp)))
            
            %>% distinct(ident)
            %>% select(ident)
            %>% mutate(filière = "Patho. Digest.")
) -> IDENT_PATHO_DIG
(
  FIXE_FILIÈRES_IMPAIR
  %>% rows_update(IDENT_PATHO_DIG, unmatched = "ignore")
  %>% table_temporaire(FIXE_FILIÈRES_PAIR)
)

