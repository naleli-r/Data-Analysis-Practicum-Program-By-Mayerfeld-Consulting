library(haven)
titanic <- read_sav("C:/Users/nalel/OneDrive - University of Cape Town/Desktop/Mayerfeld Consulting/Datasets/Titanic_2_SPSS.sav")
View(titanic)

tapply(titanic$fare, titanic$pclass, summary)
 df_male <- titanic$Gender==0
 df_female <- titanic$Gender ==1
 
 tapply(df_female$fare, df_female$pclass, summary)
 
titanic %>% 
  filter(Gender==1 & pclass==1) %>% 
  summarize(mean_fare = mean(fare))


ave_men <- mean(titanic)

average <- mean(titanic$fare[titanic$Gender==0 & titanic$pclass==3])
average

new_df_female <- titanic %>% filter(Gender==1)
tapply(new_df_female$fare, new_df_female$pclass, summary) # 5

new_df_male <- titanic %>% filter(Gender==0)
tapply(new_df_male$fare, new_df_male$pclass, summary)

tapply(titanic$fare, titanic$Residence, summary)

df_country <- titanic%>% filter(pclass==2)
tapply(df_country$fare, )



new_df_res0 <- titanic %>% filter(Residence==0)
tapply(new_df_res0$fare, new_df_res0$pclass, summary)

new_df_res0 <- titanic %>% filter(Residence==1)
tapply(new_df_res0$fare, new_df_res0$pclass, summary)

new_df_res0 <- titanic %>% filter(Residence==2)
tapply(new_df_res0$fare, new_df_res0$pclass, summary)

on_board <- titanic %>% filter(Residence==0)


titanic %>% 
  filter(Residence==0) %>% 
  count()

titanic %>% 
  filter(Residence==1) %>% 
  count()

titanic %>% 
  filter(Residence==2) %>% 
  count()

tapply(titanic$age, titanic$Gender, summary)

#mean age of men in 3rd class
titanic %>%
  filter(Gender==0)
tapply(titanic$age, titanic$pclass, summary) #25 years

titanic %>%
  filter(pclass==3)
tapply(titanic$age, titanic$Gender, summary) #31 years