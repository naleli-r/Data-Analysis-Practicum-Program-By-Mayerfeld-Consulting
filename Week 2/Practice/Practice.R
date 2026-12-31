library(haven)
df <- read_sav("Datasets/Titanic_2_SPSS.sav")
View(df)

labelled::look_for(df)

#1
sum(df$survived, na.rm=TRUE)

#2
survivor_women <- df$Gender == 1  & df$survived == 1
sum(survivor_women, na.rm=TRUE)

#3
survivor_men <- df$Gender == 0 & df$survived == 1
sum(survivor_men, na.rm=TRUE)

#4
american_surv <- df$Residence == 0 & df$survived == 1
sum(american_surv, na.rm=TRUE)

british_surv <- df$Residence == 1 & df$survived == 1
sum(british_surv, na.rm=TRUE)

#5
f_surv <- df$pclass == 1 & df$survived == 1
sum(f_surv, na.rm=TRUE)

sec_surv <- df$pclass == 2 & df$survived == 1
sum(sec_surv, na.rm=TRUE)

thr_surv <- df$pclass == 3 & df$survived == 1
sum(thr_surv, na.rm=TRUE)

#6
f_died <- df$pclass == 1 & df$survived == 0
sum(f_died, na.rm=TRUE)

sec_died <- df$pclass == 2 & df$survived == 0
sum(sec_died, na.rm=TRUE)

thr_died <- df$pclass == 3 & df$survived == 0
sum(thr_died, na.rm=TRUE)

#more
deadWomenthird <- thr_died & df$Gender == 1
sum(deadWomenthird, na.rm=TRUE)
deadMenthird <- thr_died & df$Gender == 0
sum(deadMenthird, na.rm=TRUE)

deadAmricfrst <- df$survived == 0 & df$Residence == 0 & df$pclass == 1
sum(deadAmricfrst, na.rm=TRUE)
deadAmricsec <- df$survived == 0 & df$Residence == 0 & df$pclass == 2
sum(deadAmricfrst, na.rm=TRUE)
deadAmricthr <- df$survived == 0 & df$Residence == 0 & df$pclass == 3
sum(deadAmricthr, na.rm=TRUE)

deadBritfrst <- df$survived == 0 & df$Residence == 1 & df$pclass == 1
sum(deadBritfrst, na.rm=TRUE)
deadBritsec <- df$survived == 0 & df$Residence == 1 & df$pclass == 2
sum(deadBritsec, na.rm=TRUE)
deadBritthr <- df$survived == 0 & df$Residence == 1 & df$pclass == 3
sum(deadBritthr, na.rm=TRUE)

