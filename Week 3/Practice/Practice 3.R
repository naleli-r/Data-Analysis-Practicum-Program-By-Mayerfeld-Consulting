library(ggplot2)
library(haven)
df <- read_sav("Datasets/Birthweight_reduced_kg_SPSS.sav")
View(df)

#binary and cont. (point-biserial...part of pearson)
cor.test(df$Birthweight, df$mage35, method="pearson") #-0.11, weak negative r.ship

model <- lm(Birthweight~mage35, data=df)
anova(model) #0.49>0.05, not stat. sig. r.ship therefore, mage35 cannot be used to predict birthweight
summary(model) #mage35 accounts for 1.19% of the variation in birthweight

ggplot(aes(x=mage35, y=Birthweight), data=df) + geom_point() + labs(x="Mothers over 35", y="Birthweight") + geom_smooth(method=NULL)

lesiduwali <- resid(model)
plot(fitted(model), lesiduwali)
qqnorm(lesiduwali)
qqline(lesiduwali)

#trying based on code academy knowledge
ggplot(aes(x=mheight, y=Birthweight), data=df) + geom_point(aes(color=Length, )) + geom_smooth() #can't be binary (smoker)
#points coloured based on lengh od the child
model1 <- lm(Birthweight~mheight, data=df)
anova(model1)
summary(model1)

ggplot(aes(x=Gestation, y=Birthweight), data=df) + geom_point(color="pink") 
ggplot(aes(x=Gestation, y=Birthweight), data=df) + geom_point(aes(color=Length)) + geom_smooth() #more linear
ggplot(aes(x=mage, y=Birthweight), data=df) + geom_point(aes(color=fage))#works with discrete variable 
