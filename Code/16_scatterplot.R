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
# copy/paste the function im.loess() inside R
# now you can use it
im.loess(ndvi[[1]], ndvi[[2]])



