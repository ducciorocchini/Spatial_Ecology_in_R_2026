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

# Exercise: change the number of points to 100
im.loess(ndvi[[1]], ndvi[[2]], n=100)

# Decrease the sample to 10  and look at what happens to p and CIs
im.loess(ndvi[[1]], ndvi[[2]], n=10)

# The graphs are different in general since there is a random selection of points
# Use the seed parameter to make a common graph: seed=2, n=100
im.loess(ndvi[[1]], ndvi[[2]], n=100, seed=2)

# Regresssion line: y = a + bx approximating the points
# OLS: Ordinary Least Square
# Book: https://www.isa.ulisboa.pt/cef/public/SAFMOD/textos/R/Michael%20J.%20Crawley%20-%20The%20R%20Book.pdf
im.loess(ndvi[[1]], ndvi[[2]], n=100, seed=2, reg_line=TRUE)

# Are Feb and May the same value?
# One to one line: slope = 1, interceopt = 0, y=a+bx=0+1x=x, y=x
im.loess(ndvi[[1]], ndvi[[2]], n=100, seed=2, reg_line=TRUE, one_to_one_line=TRUE)

# Exercise: plot the AUG image on top of the FEB image and demonstrate the same:
# NDVI is always higher in August
im.loess(ndvi[[1]], ndvi[[3]], n=100, seed=2, reg_line=TRUE, one_to_one_line=TRUE)

# Use november instead of February
im.loess(ndvi[[4]], ndvi[[3]], n=100, seed=2, reg_line=TRUE, one_to_one_line=TRUE)

# Changing axis labels
im.loess(ndvi[[4]], ndvi[[3]], n=100, seed=2, 
         reg_line=TRUE, one_to_one_line=TRUE,
         xlab="NDVI November", ylab="NDVI August")




