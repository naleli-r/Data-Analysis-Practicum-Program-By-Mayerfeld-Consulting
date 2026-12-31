#LOAD PACKAGES
x<-c("plyr", "dplyr", "tidyr", "moments","ppcor","ggplot2","hrbrthemes", "MASS")
lapply(x, require, character.only = TRUE)

# We want to test relationship between variables birth weight and head circumference

df <- Birthweight_reduced_kg_SPSS

# Glance over variables, names, labels
labelled::look_for(df)

# Assumption #1: Linear relationship 
ggplot(aes(x=Headcirc, y=Birthweight), data = df) +
  geom_point() +
  labs (x = "Head circumference", y = "Birth weight") +
  geom_smooth(method=NULL)

# Assumption #2: Normality of variables "birthweight" and "headcirc"
shapiro.test(df$Headcirc)
shapiro.test(df$Birthweight)

#Pearson's correlation test
cor_res1 <- cor.test(df$Headcirc, df$Birthweight, method = "pearson")

#Spearman's correlation test
cor_res2 <- cor.test(df$Headcirc,df$Birthweight, method = "spearman")
