# Code to perform scatterplots between layers

# Packages
library(terra)
library(imageRy)

# Importing images
im.list()
ndvi <- im.import("Sentinel2_NDVI")

# Layers:
# February
# May
# August
# November

names(ndvi)<- c("FEB", "MAY", "AUG", "NOV")
ndvi

# Rough scatterplot
plot(ndvi[[1]], ndvi[[2]])

# Using Locally Estimated Scatterplot Smoothing
# copy/paste the function im.loess() inside R:
# https://github.com/ducciorocchini/imageRy/blob/main/R/im.loess.R
# Or you copy paste the function, or you make of the following link with the source() function
source("https://raw.githubusercontent.com/ducciorocchini/imageRy/main/R/im.loess.R")

# now you can use it
im.loess(ndvi[[1]], ndvi[[2]])



