library(haven)
library(ggplot2)
library(car)
crime <- read_sav("Datasets/Crime_SPSS.sav")
View(crime)

labelled::look_for(crime)

#check corr. of crime rate and youth
shapiro.test(crime$CrimeRate) #0.8508>0.05, norml
shapiro.test(crime$Youth) #0.03608<0.05, not norml
#so not pearson but shaprio 
cor.test(crime$CrimeRate, crime$Youth, method="spearman") #-0.007000696 

#corr. of crime rate and education
shapiro.test(crime$CrimeRate) #0.8508>0.05, normal
shapiro.test(crime$Education) #0.9573>0.05, normal
cor.test(crime$CrimeRate, crime$Education, method="pearson") #0.1570047, very weak positive
ggplot(aes(x=Education, y=CrimeRate), data = crime) + geom_point() + labs(x = "Education", y = "Crime rate") + geom_smooth(method = lm) #non-linear

model <- lm (CrimeRate~Education, data=crime)
anova(model) #0.2919>0.05, no stat. sig. linear r.ship
summary(model) #Education accounts for 24.65% of the variance in crime rate

standE <- scale(crime$Education) #scale produces z-scores
View(standE) #no outliers

outL = 3.3
if (max(standE) > outL | min(standE) < -(outL)){
  cat("There are outliers.")
} else {
  cat("There are no outliers.")
} #no outliers

residuals <- resid(model)
plot(fitted(model), residuals) #random, what we want ... homoscedasticity

qqnorm(residuals)
qqline(residuals) #normal

#now for education and wage (is there a r.ship)
shapiro.test(crime$Education) #0.9573>0.05, normal
shapiro.test(crime$Wage) #0.3375>0.05, normal 
cor.test(crime$Education, crime$Wage, method="pearson") #0.5191868, moderate positive ... pv 0.0001845, very low
ggplot(aes(x=Education, y=Wage), data = crime) + geom_point() + labs(x = "Education", y = "Wage") + geom_smooth(method = NULL) #linear (a little)

model1 <- lm(Wage~Education, data  = crime)
anova(model1) #0.0001845<0.05, stat. sig. linear r.ship
summary(model1) #Education accounts for 26.96% of the wages paid

residuals1 <- resid(model1)
plot(fitted(model), residuals1) #random, what we want ... homoscedasticity

qqnorm(residuals1)
qqline(residuals1) #normal

#crime rate (cont.) and southern states (binary) (1 is yes, 0 is no)
cor.test(crime$CrimeRate, crime$Southern, method="pearson") #-0.05346545, very weak negative
ggplot(aes(x=Southern, y=CrimeRate), data = crime) + geom_point() + labs(x = "Southern", y = "Crime rate") + geom_smooth(method = NULL) #assume linearity because it's part of pearson, but doesn't look that way

model2 <- lm(CrimeRate~Southern, data = crime)
anova(model2) #0.7211>0.05, not stat. sig. linear r.ship therefore whether the state is Southern or not can be used to predict crime rate
summary(model2) #Being from a Southern state accounted for 0.29% of the variance in crime rate.

#crime rate and high youth unemployment
shapiro.test(crime$CrimeRate) #0.8508>0.05, normal
shapiro.test(crime$HighYouthUnemploy) #2.875e-10<0.05, not normal so not pearson but spearman

cor.test(crime$CrimeRate, crime$HighYouthUnemploy, method="pearson") #r=-0.2860325, weak negative
ggplot(aes(x=HighYouthUnemploy, y=CrimeRate), data=crime) + geom_point() + labs(x="High Yth Unemplmt", y="Crime rate") + geom_smooth(method=NULL) #assume linearity
model3 <- lm(CrimeRate~HighYouthUnemploy, data=crime)
anova(model3) # 0.05129 > 0.05, not stat. sig. linear r.ship therefore high yth unemplmt can't be used to predict crime rates
summary(model3) #high yth unmplmt can account for 8.18% of the variance in crime rate

#do wages have to do anything with the crime rate
shapiro.test(crime$CrimeRate) #0.8508>0.05, normal
shapiro.test(crime$Wage) #0.3375>0.05, normal ... pearson

cor.test(crime$CrimeRate, crime$Wage, method="pearson") #r=0.424853, moderately positive 
ggplot(aes(x=Wage, y=CrimeRate), data=crime) + geom_point() + labs(x="Wages", y="Crime rate") + geom_smooth(method=NULL) #doesn't seem linear...
model4 <- lm(CrimeRate~Wage, data=crime)
anova(model4) #0.002914<0.05, stat. sig. linear r.ship ... wages can be used to predict crime rate
summary(model4) #wages can account for 18.05% of the variance in crime rate
#predict the crime rate of states with weekly wages 600
35.97031+(0.12722*600) #112.3023
residuals2 <- resid(model4)
plot(fitted(model4), residuals2) #homoscendasticity ... linear
qqnorm(residuals2)
qqline(residuals2) #normal