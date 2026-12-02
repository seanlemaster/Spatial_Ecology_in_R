# Code for hexagon binning graphs
#install.packages("hexbin")

library(hexbin)
library(terra)
library(imageRy)

sentdol <- im.import("sentinel.dolomites")

n <- ncell(sentdol)
l <- nlyr(sentdol)
n*l
# this gives you how many total values there are 

#simple plot
plot(sentdol[[1]], sentdol[[2]])
