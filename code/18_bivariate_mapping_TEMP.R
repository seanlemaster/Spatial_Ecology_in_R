# Code to develop bivariate mapping 

library(terra)
library(imageRy)

# import the set 
sent <- im.import ("sentinel.png")

# Bivariate mapping 
im.bivariate(sent[[1]], sent[[2]], xlab="NIR", ylab="red")
