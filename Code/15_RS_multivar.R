# Code for implementing multivariate analysis on remote sensing data

# Packages
# install.packages("GGally")

library(terra)
library(imageRy)
library(GGally)
library(patchwork)

# Importing the data
im.list()
sent <- im.import("sentinel.png")

# layer 1 = NIR
# layer 2 = red
# layer 3 = green

# N (N-1) / 2 : number of graphs
# Image with 10 layers: (10 * 9) / 2 = 45 graphs
# Image with three layers: (3 * 2) / 2 = 3 graphs

pairs(sent)

# using GGally::ggpairs() function to make a fancier piars  

set.seed(42)

bands <- terra::spatSample(
  sent,
  size = 1000,
  method = "random",
  na.rm = TRUE,
  as.df = TRUE
)

names(bands) <- c("NIR", "Red", "Green")

ggpairs(bands)

# Exercise: select 100 points and make the graph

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

# Exercise:
# Import all the Sentinel2_NDVI etc. images in a single stack
# Apply the ggpairs() function to the stack
# How many bands were present in the original stack? How many pairwise plots you attained?

# Importing the data
ndvi <- im.import("Sentinel2_NDVI")

# Creating data for the plot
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

# Number of layers:
# nlyr(ndvi) = 4
# N (N-1) / 2 : (4 * 3) / 2 = 6 graphs

# Multivariate analysis of the sentinel data of the Similaun Glacier (sent set)

sentpc <- im.pca(sent)

# Percentage of variability of the priginal set maintained by the PC1
totvar <- 71.610832+60.165810+6.644724
# 71 : totvar = x : 100
# 71.610832 * 100 / totvar = x
# 60.165810 * 100 / totvar

# Calculating the standard deviation of PC1
sdpc1 <- focal(sentpc[[1]], mw=3, fun="sd")
plot(sdpc1)

# Make a comparison with the NIR based sd
sdnir <- focal(sent[[1]], mw=3, fun="sd")
plot(sdnir)

# Multiframe comparison using patchwork
p1 <- im.ggplot(sdnir, col=viridis(100))
p2 <- im.ggplot(sdpc1)
# with patchwork:
p1 + p2
