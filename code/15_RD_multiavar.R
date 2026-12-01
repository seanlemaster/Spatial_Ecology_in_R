# code to implement multivairate analysis on remote sensing data.

library(terra)
library(imageRy)
library(GGally)
library(patchwork)


#importing the data 
sent <- im.import("sentinel.png")

## N (N-1)/2 : number of graphs 
# Image with 10 layers: 10*9//2 = 45 graphs

set.seed(42)

bands <- terra::spatSample(
  sent,
  size = 100,
  method = "random",
  na.rm = TRUE,
  as.df = TRUE
)

names(bands) <- c("NIR", "Red", "Green")

ggpairs(bands)


# Exercise: import all the sentinel2_NDVI images in a single stack.
# apply the ggpairs(_ function
# how many bands were present in the original stack? how many pairwise plots you attained?

ndvi <- im.import("Sentinel2_NDVI")

set.seed(42)

bands <- terra::spatSample(
  ndvi,
  size = 100,
  method = "random",
  na.rm = TRUE,
  as.df = TRUE
)

names(bands) <- c("FEB", "MAY", "AUG", "NOV")

ggpairs(bands)

ndvi 
# this tells you the number of pbands present as the last variable in dimensions 

# Number of layers: 4

# Multivar analysis 
sentpc <- im.pca(sent)
#gives values of the firest principle component 

# Percentage of variability o fthe original set maintained by the PC1
#sum the three values it gives you
totvar <- 71.783823+56.055282+5.892695

# 1st component
71.783823*100 / totvar  # the answer is the percent  # this is the 1st princinple component because it is the component with the highest correlationnb
# 2nd component:
56.055282*100 / totvar 

# Calculating the standard deviation of PC1
sdpc1 <- focal(sentpc[[1]], mw=3, fun="sd")
plot(sdpc1)

# make a caomparisonw with the NIR based sd
sdnir <- focal(sent[[1]], mw=3, fun="sd")
plot(sdpc1)

# multiframe comparison using patchwork
p1 <- im.ggplot(sdnir)
p2<-im.ggplot(sdpc1)
p1 + p2
