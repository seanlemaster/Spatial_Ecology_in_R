# Code for hexagon binning graphs
#install.packages("hexbin")

library(hexbin)
library(terra)
library(imageRy)
library(ggplot2)
library(viridis)

sentdol <- im.import("sentinel.dolomites")

n <- ncell(sentdol)
l <- nlyr(sentdol)
n*l
# this gives you how many total values there are 

#simple plot
plot(sentdol[[1]], sentdol[[2]])

# Passing data to dataframe 
blu <- as.data.frame(sentdol[[1]])
NIR <- as.data.frame(sentdol[[4]])

# Checking the set
head(blu)
head(NIR)

# Change the number of bins 
hb <- hexbin(blu[[1]], NIR[[1]], xbins=10)
plot(hb)

# Using ggplot2 to create hexagon binning 
rn <- data.frame(x=rnorm(10000), y=rnorm(10000))

# Checking the dataset
pairs(rn)
hist(rn$x)
hist(rn$y)
head(rn)

# applying the ggplot: common
ggplot(rn, aes(x=x, y=y)) +
  geom_point() +
  coord_fixed()

# hexagon binning plot
ggplot(rn, aes(x=x, y=y)) +
  geom_hex() +
  coord_fixed()

# Changing the legend 
ggplot(rn, aes(x=x, y=y)) +
  geom_hex() +
  coord_fixed() +
  scale_fill_viridis(option="mako", direction=1)

# Export , make sure you set working directory first
pdf("hexagons.pdf")
ggplot(rn, aes(x=x, y=y)) +
  geom_hex() +
  coord_fixed() +
  scale_fill_viridis(option="mako", direction=1)
dev.off()
