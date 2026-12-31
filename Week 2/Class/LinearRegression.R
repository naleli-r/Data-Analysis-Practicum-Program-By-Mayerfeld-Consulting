#LOAD PACKAGES
x<-c("plyr", "dplyr", "tidyr", "moments","ppcor","ggplot2","hrbrthemes", "car")
lapply(x, require, character.only = TRUE)

# We want to fit linear regression model to predict head circumference
# based on birth weight

df <- Birthweight_reduced_kg_SPSS

# Fit linear regression model ... lm(y~x, data=df)
model <- lm(Headcirc ~ Birthweight, data = df)


#ASSUMPTIONS

# Assumption #1: Linear relationship 
# scatterplot, add linear regresison line
ggplot(aes(Headcirc, Birthweight), data = df) +
  geom_point() +
  labs (x = "Head circumference", y = "Birth weight") +
  stat_smooth(method = NULL) #lm is straight line, #NULL is best fitting line

# Assumption #2: Check for outliers of independent variable (values above +- 3.3)
standBW <- scale(df$Birthweight) #scale produces z-scores
View(standBW)

# More elegant way
outL = 3.3 # define threshold
if (max(standBW) > outL | min(standBW) < -(outL)){
  cat("There are outliers.")
} else {
  cat("There are no outliers.")
}

# Assumption #3: Check independence of observation (autocorrelation)
durbinWatsonTest(model)

# Assumption #4: Calculate residuals
residuals <- resid(model)
#plot them against the model to assess homoscedasticity
plot(fitted(model), residuals)

# Assumption #5: Create Q-Q plot for residuals to assess normality of residuals
qqnorm(residuals)
#add a straight diagonal line to the plot
qqline(residuals)

# Assess the model
# GOODNESS OF FIT
summary(model)

#we see that F-statistic is 35.29 with p value lower than 5% (p < .0001) which means the model is significant
#and that we have statistically significant linear relationship between the variables Headcirc and Birthweight

#R squared is 0.4687 which is equal to 47% meaning that birth weight variable can explain 47% of variation in head circumference

#we see that both intercept and birthweight are significant predictors (p<.05)

#calculate lower (2.5%) and upper (97.5%) bound for 95% confidence interval
confint(model)

#Multipile regression
model0 <- lm(Headcirc ~ Birthweight + Gestation, data = df)

ggplot(aes(Headcirc, Gestation), data = df) +
  geom_point() +
  labs (x = "Head circumference", y = "Gestation") +
  stat_smooth(method = NULL) #lm is straight line, #NULL is best fitting line

standG <- scale(df$Gestation) #scale produces z-scores
View(standG)

outL = 3.3 # define threshold
if (max(standG) > outL | min(standG) < -(outL)){
  cat("There are outliers.")
} else {
  cat("There are no outliers.")
}

#his thing
#mahal... - multivariate outliers
X <- model.matrix(model0)[, -1, drop = FALSE] #drop intercept
#maha...for each observation (based on predictors)
md <- mahalanobis(X,colMeans(X), cor(X))
View(md)
md_df <- data.frame(mahalanobis = md) #stating that I only want the md column
View(md_df)
#more clean way
outL = 13.816 #define threshold df=2 (2 indep), si=0.001 
if(max(md_df)>outL | min(md_df)>-(outL)){
  cat("There are multivariate outliers")
}else{
  cat("There are no multivariate outliers.")
}
#multicollinearity
vif(model0)

summary(model0)