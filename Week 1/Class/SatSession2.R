install.packages("readr")
library(readr)
library(dplyr)
library(haven)
ship <- read_sav("C:/Users/nalel/OneDrive - University of Cape Town/Desktop/Mayerfeld Consulting/Datasets/Titanic_2_SPSS.sav")
View(ship)

labelled::look_for(ship)

#1, 2, 3
tapply(ship$fare, ship$pclass, summary)

#4
summary(ship$fare[ship$Gender==1 & ship$pclass==1])

#5
summary(ship$fare[ship$Gender==0 & ship$pclass==3])

#6
summary(ship$fare[ship$Gender==1 & ship$pclass==1]) #women
summary(ship$fare[ship$Gender==0 & ship$pclass==1]) #men

#7
summary(ship$fare[ship$pclass==2 & ship$Residence==0]) #American
summary(ship$fare[ship$pclass==2 & ship$Residence==1]) #British

#8
sum(ship$Residence==2)
sum(ship$Residence==2, na.rm=TRUE) #includes the empty ones too

#9
tapply(ship$age,ship$Gender, summary)
summary(ship$age[ship$Gender==0 & ship$pclass==3])

#10
tapply(ship$age, ship$pclass, summary)
