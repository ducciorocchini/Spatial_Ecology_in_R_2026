library(terra)
library(imageRy)
library(cblindplot)

ndvirain <- im.import("NDVI_rainbow.png")
ndvirain <- flip(ndvirain)
plot(ndvirain)

cblind.plot(ndvirain, cvd="protanopia")
cblind.plot(ndvirain, cvd="deuteranopia")
cblind.plot(ndvirain, cvd="tritanopia")





