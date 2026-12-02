# Code for hexagon binning graphs

# Packages
# install.packages("hexbin") # install the package from the CRAN (Comprehensive R Archive Network)
library(hexbin)
library(terra)
library(imageRy)

# Importing data
im.list()
sentdol <- im.import("sentinel.dolomites")
n <- ncell(sentdol)
l <- nlyr(sentdol)
n*l

# Common plot
plot(sentdol[[1]], sentdol[[2]])
plot(sentdol[[1]], sentdol[[4]])

