#Installing Packages

install.packages("tidyverse")
library(tidyverse)

data <- Data_for_RStudio

#- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
#Data structure and names
str()

names(data) <- make.names(names(data))
colnames(data)

#- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
#Running Model

model <- lm(
  Aggregate.rating ~ Cuisines + Indian.Cuisines +
    South.Asian +
    East.and.Southeast.Asian +
    Middle.Eastern.and.Central.Asian +
    European +
    American.and.Fusion +
    Street.and.Snack.Style +
    Sweets..Bakery..and.Beverages +
    Pan.Asian.and.Global.Fusion +
    Distance.from.City.Center +
    Nearby.Competition +
    Average.Cost.for.two +
    Has.Online.delivery +
    Is.delivering.now +
    Votes,
  data = data)

summary(model)
print(model)

#- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
#Install Packages for Interpretation as suggested by GPT 

install.packages("lm.beta")
library(lm.beta)
standardized_model <- lm.beta(model)
summary(standardized_model)


