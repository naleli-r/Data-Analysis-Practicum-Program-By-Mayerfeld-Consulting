install.packages("car") 
install.packages("moments")
library(moments)
library(car) 
library(ggplot2)
library(haven)
df <- read_sav("C:/Users/nalel/OneDrive - University of Cape Town/Desktop/Mayerfeld Consulting/Week 2/Week 2/Homework/Birthweight_reduced_kg_SPSS.sav")
View(df)

#1
cor.test(df$fage, df$Birthweight, method = "spearman")
#2
shapiro.test(df$fage)
#summary(df$fage)
#skewness(df$fage)
#sd(df$fage)

shapiro.test(df$Birthweight)
#summary(df$Birthweight)
#skewness(df$Birthweight)
#sd(df$Birthweight)

#3
cor.test(df$fage, df$Birthweight, method = "spearman")

#4
model1 <- lm(fage ~ Birthweight, data = df)
summary(model1)
ggplot(aes(x=fage, y=Birthweight), data = df) + geom_point() + labs (x = "Father's Age", y = "Birth weight") + geom_smooth(method=NULL)

#5
cor.test(df$fage, df$Birthweight, method = "spearman")

#7
cor.test(df$smoker, df$Birthweight, method="pearson")
ggplot(aes(x=smoker, y=Birthweight), data = df) + geom_point() + labs (x = "Smoker", y = "Birth weight") + geom_smooth(method=NULL)

#9
ggplot(aes(x=Length, y=Birthweight), data = df) + geom_point() + labs (x = "Length of baby", y = "Birth weight") + geom_smooth(method=NULL)


#10, 11
summary(df$Birthweight)
summary(df$Length)
skewness(df$Birthweight)
skewness(df$Length)
shapiro.test(df$Birthweight) # p-value = 0.9685>0.5 ... normal
shapiro.test(df$Length) #p-value = 0.05366>0.5 ... normal (slightly) ... so we use pearson
cor.test(df$Length, df$Birthweight, method="pearson")
model <- lm(Length ~ Birthweight, data = df)
summary(model)

residuals <- resid(model)
plot(fitted(model), residuals)

qqnorm(residuals)
qqline(residuals)

# Assumption #2: Check for outliers of independent variable (values above +- 3.3)
standL <- scale(df$Length) #scale produces z-scores
View(standL)

# More elegant way
outL = 3.3 # define threshold
if (max(standL) > outL | min(standL) < -(outL)){
  cat("There are outliers.")
} else {
  cat("There are no outliers.")
}

#12, 13
shapiro.test(df$Birthweight) #p-value = 0.9685
shapiro.test(df$Length) #p-value = 0.05366
shapiro.test(df$Headcirc) #p-value = 0.0669

cor.test(df$Birthweight, df$Length, method="pearson")
cor.test(df$Headcirc, df$Length, method="pearson")
cor.test(df$Headcirc, df$Birthweight, method="pearson")



#18, 19
model2 <- lm(Length ~ mheight, data = df)
durbinWatsonTest(model2)
#lemme see

#20, 21
resid_l_h <- resid(model2)
plot(fitted(model), resid_l_h)


#22
summary(model2)

#23
ggplot(aes(x=mheight, y=Length), data=df) + geom_point() + labs (x = "Mother's Height", y = "Baby's Length") + geom_smooth(method=lm)
cor.test(df$mheight, df$Length, method="pearson")
anova(model2)

#25, 
summary(model2)

#28
baby_length <- 15.33419+(0.21890*170) #52.54719

#29
anova(model2)
summary(model2)
#30
model3 <- lm(Length~fage, data = df)
anova(model3)
