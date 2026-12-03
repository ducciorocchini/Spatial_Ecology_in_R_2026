# Code to develop bivariate mapping
library(terra)
library(imageRy)

# Import the set
sent <- im.import("sentinel.png")

# Bivariate mapping
im.bivariate(sent[[1]], sent[[2]], xlab="NIR", ylab="red")

# Pairing with bivariate mapping
# Caution!: slow function
im.pairs(sent)
