#setwd("C:\Users\nalel\OneDrive - University of Cape Town\Desktop\Mayerfeld Consulting")

setwd("C:\\Users\\nalel\\OneDrive - University of Cape Town\\Desktop\\Mayerfeld Consulting")
library(ggplot2)
library(writexl)
library(haven)
pu_line <- read_sav("Datasets/PickUpLines.sav")
View(pu_line)

labelled::look_for(pu_line)

#asian
sum(pu_line$Ethnicity==1, na.rm=TRUE)
#african
sum(pu_line$Ethnicity==2, na.rm=TRUE)
#latino
sum(pu_line$Ethnicity==3, na.rm=TRUE)
#white
sum(pu_line$Ethnicity==4, na.rm=TRUE)
#other
sum(pu_line$Ethnicity==5, na.rm=TRUE)

tapply(pu_line$Scent==2, pu_line$YearInSchool, sum)

tapply(pu_line$Scent==1, pu_line$YearInSchool, sum)
sum(pu_line$Scent==1)

tapply(pu_line$Ethnicity==3, pu_line$YearInSchool, sum)

tapply(pu_line$YearInSchool==4, pu_line$Ethnicity, sum)

tapply(pu_line$YearInSchool==1, pu_line$Ethnicity, sum)

tapply(pu_line$Scent==1, pu_line$Ethnicity, sum)

shapiro.test(pu_line$PickUp)
shapiro.test(pu_line$Receptivity)
cor.test(pu_line$PickUp, pu_line$Receptivity, method="pearson")
model <- lm(Receptivity~PickUp, data=pu_line)
anova(model) #0.007416>0305, stat. sig. 
summary(model)
ggplot(aes(x=PickUp, y=Receptivity), data=pu_line) + geom_point() + labs(x="Pick Up Line", y="Receptivity of Line")  + geom_smooth(method=NULL) #not running
residuals <- resid(model)
plot(fitted(model), residuals)
qqnorm(residuals) #pattern, not homoscendisticity
qqline(residuals)

write_xlsx(pu_line, "PickUpLines.xlsx")