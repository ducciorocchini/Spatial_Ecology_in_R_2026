library(imageRy)

# Code for bivariate mapping
sent <- im.import("sentinel.p")

# Bivariate mapping
im.bivariate(sent[[1]], sent[[2]], xlab="blabla", ylab="blabla")

# Pairs with bivariatemaps
# caution: slow function
im.pèairs(sent)

