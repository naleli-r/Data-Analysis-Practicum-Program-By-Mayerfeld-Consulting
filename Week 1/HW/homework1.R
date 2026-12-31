install.packages("moments")
library(moments)

library(haven)
birthweight <- read_sav("C:/Users/nalel/OneDrive - University of Cape Town/Desktop/Mayerfeld Consulting/Week 1/Week 1/Homework/Birthweight_reduced_kg_SPSS.sav")
View(birthweight)

#1
mean_weight_non_s <- tapply(birthweight$Birthweight, birthweight$smoker, summary)
mean_weight_non_s


#2
mean_weight_s <- tapply(birthweight$Birthweight, birthweight$smoker, summary)
mean_weight_s

#3
mean_head_c_non_s <- tapply(birthweight$Headcirc, birthweight$smoker, summary)
mean_head_c_non_s

#4
mean_ges_ag_s <- tapply(birthweight$Gestation, birthweight$smoker, summary)
mean_ges_ag_s

#5
max_head_c_non_s <- tapply(birthweight$Headcirc, birthweight$smoker, summary)
max_head_c_non_s 

#6
min_ges_age_s <- tapply(birthweight$Gestation, birthweight$smoker, summary)
min_ges_age_s

#9, 10
range_bw_s <- tapply(birthweight$Birthweight, birthweight$smoker, summary)
range_bw_s
answer_s <- 4.57-1.92
answer_s
answer_ns <- 4.55-2.65
answer_ns

#11, 12
norm_dis <- tapply(birthweight$Headcirc, birthweight$smoker, shapiro.test)
norm_dis

#13
z_score <- tapply(birthweight$Headcirc,birthweight$smoker, summary)
z_score
tapply(birthweight$Headcirc, birthweight$smoker, sd)

#14
skew_ns <- tapply(birthweight$Birthweight, birthweight$smoker, skewness)
print(skew_ns)
tapply(birthweight$Birthweight, birthweight$smoker, summary)

#15, 16
norm_bw_s <- tapply(birthweight$Birthweight, birthweight$smoker, shapiro.test)
norm_bw_s

#18
tapply(birthweight$Birthweight, birthweight$smoker, summary)
tapply(birthweight$Birthweight, birthweight$smoker, sd)
(4.2-3.134)/0.6312471

#19, 20
length_ns <- tapply(birthweight$Length, birthweight$smoker, shapiro.test)
length_ns

#21
z_score_ns <- tapply(birthweight$Length, birthweight$smoker, summary)
z_score_ns

tapply(birthweight$Length, birthweight$smoker, sd)

(48.5-51.80)/3.254147

#22
tapply(birthweight$Length, birthweight$smoker, summary)
tapply(birthweight$Length, birthweight$smoker, sd)
(55-51.8)/3.254147
