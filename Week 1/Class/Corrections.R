library(haven)
install.packages("writexl")
library(writexl)

titanic <- read_sav("C:/Users/nalel/OneDrive - University of Cape Town/Desktop/Mayerfeld Consulting/Datasets/Titanic_2_SPSS.sav")
View(titanic)

# Write to Excel
write_xlsx(titanic, "Titanic_2_SPSS.xlsx")