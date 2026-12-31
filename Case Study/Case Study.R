library(haven)
#bse <- read_dta("CaseStudyBSE/UKDA-6970-stata/BSE_2010.dta")
#View(bse)
library(dplyr)

#if using the excel
#library(readxl)
#bse <- read_excel("C:/Users/nalel/OneDrive - University of Cape Town/Desktop/Mayerfeld Consulting/CaseStudyBSE/CaseStudyBSE.xlsx")
#View(bse)

#the big question is:
  # does ANNUAL HOUSEHOLD INCOME (zqinc) play a role in MINORITY'S (zq101) POLITICAL PARTY IDENTIFICATION (bq9_1)
anHousInc <- labelled::look_for(bse, "zqinc")
party <- labelled::look_for(bse, "bq9_1")

anHousInc
party

#check for missing data and empty cells
distinct(bse, zqinc)
table(bse$zqinc)
sum(bse$zqinc==17) #not stated

distinct(bse, bq9_1)
table(bse$bq9_1)
sum(bse$bq9_1==6)  #plaid cymru
sum(bse$bq9_1==15) #not stated

#exclude missing data and empty cells
bse$zqinc[bse$zqinc %in% c(-2, -1, 17)] <- NA 
bse$bq9_1[bse$bq9_1 %in% c(-2, -1, 6, 15)] <- NA 


#chi square test of independence
#only did annual household income and political party id. 
#because only minorites partook in survey
chisq.test(bse$bq9_1, bse$zqinc)

#he said we should include Cramér’s V 
  #measure of association between 2 categorical variables
  #0-1, 0 is no association, 1 is perfect association
install.packages("vcd")
library(vcd)

#needs contingency table first
cont_table <- table(bse$bq9_1, bse$zqinc)
#calcs association stats, including Cramér’s V
results <- assocstats(cont_table)
#extract Cramér’s V
cramers_v <- results$cramer
print(cramers_v) #0.08324808, very close to 0, therefore no association