# Bivariate mapping

*Spatial Ecology in R*

A bivariate map shows **where particular combinations of two variables occur**. In a raster, each pixel has two values, one from each layer. In a classified bivariate map, the pixel’s color identifies the pair of classes those values belong to.

For example, a map with a vegetation index on the X-axis and soil moisture on the Y-axis shows where high vegetation index values coincide with high soil moisture and where the two variables fall into different classes.

## From values to colors

1. **Match the cells.** The two rasters must share a grid, with the same extent, resolution, and alignment, as well as the same coordinate reference system when defined. Two layers of the same `SpatRaster` already share a grid. If either value is missing, display the pixel as missing data.
2. **Classify X and Y.** In a three-class scheme, each value is assigned to low (1), medium (2), or high (3). Choose the class breaks separately for each variable.
3. **Combine the classes.** Three classes for X and three for Y give up to nine combinations. Assign each pair a color and use that color consistently in the map and legend.

## Reading the legend

In the figure, X increases from left to right and Y increases from bottom to top. In each square, the first number is the X class and the second is the Y class.

![Nine-color bivariate legend. The vegetation index increases to the right, and soil moisture increases upward.](figures/bivariate_legend.png)

*Figure 1. A 3 × 3 legend. The corners show the four extreme combinations.*

| Position in the legend | X class | Y class |
| --- | --- | --- |
| Bottom left | Low | Low |
| Bottom right | High | Low |
| Top left | Low | High |
| Top right | High | High |

## Following a pixel from measurement to map

![Two simulated rasters and the resulting bivariate map. The circled pixel has a high vegetation index and medium soil moisture.](figures/bivariate_rasters.png)

*Figure 2. The first two panels show the continuous values of X and Y. The third uses the colors from Figure 1 to show the joint classes. Both simulated rasters were scaled to 0–1 and classified using breaks at 1/3 and 2/3.*

The circled pixel falls into the **high** class for X and the **medium** class for Y. Find its color in the right column and middle row of the legend, at position **(3, 2)**. All pixels in that pair of classes get the same color.

## Choosing class breaks

| Method | How it works | When to use it |
| --- | --- | --- |
| **Quantiles** | For three classes, the breaks are the 33rd and 67th percentiles. Classes tend to contain similar numbers of pixels, although tied values can affect class sizes. | To highlight relatively high or low values within a scene. |
| **Equal intervals** | Divides the range into classes of equal width. The number of pixels can vary substantially between classes. | To give every class the same width on the measurement scale. |
| **Fixed thresholds** | Sets class boundaries using physical, ecological, or analytical criteria. | To compare scenes or dates using common thresholds and comparable units. |

If you calculate quantiles separately for two scenes, the same color indicates the same relative position in each scene’s distributions. To compare absolute values across scenes, apply a common set of class breaks for each variable.

## Working in R with `imageRy`

```r
library(terra)
library(imageRy)
```

These examples require a version of `imageRy` that includes `im.bivariate()`. The function is available in the [imageRy development repository](https://github.com/ducciorocchini/imageRy). Use `formals(im.bivariate)` to check the arguments in your installed version.

### Sentinel · Near-infrared and red

In the image used in class, the first layer is near-infrared (NIR) and the second is red. The `xlab` and `ylab` arguments label the two variables in the legend.

```r
sent <- im.import("sentinel.png")

im.bivariate(
  sent[[1]], sent[[2]],
  xlab = "Near-infrared (NIR)",
  ylab = "Red"
)
```

Look for pixels with relatively high NIR and relatively low red values. This combination is in the lower right if the legend axes increase as in Figure 1. Green vegetation tends to reflect strongly in the near-infrared and absorb red light. Check where this combination occurs by comparing the map with the original image.

### Blet · First and second layers

Check the names returned by `names(blet)` and the dataset description before replacing the generic layer labels.

```r
blet <- im.import("blet")
names(blet)

im.bivariate(
  blet[[1]], blet[[2]],
  xlab = "Blet · Layer 1",
  ylab = "Blet · Layer 2"
)
```

## Exercises

1. In Sentinel, find an area with high NIR and low red values. Locate it on each of the two single-layer maps.
2. In Blet, find one area where both layers have relatively high values and another where only one layer is high. Explain how you distinguish the two using the legend.
3. Compare the bivariate map with the scatterplot from `pairs(sent[[1:2]])`. Find the high-NIR, low-red combination in the scatterplot, then locate the pixels with that combination on the map.

## References

- Joshua Stevens, [Bivariate Choropleth Maps: A How-to Guide](https://www.joshuastevens.net/cartography/make-a-bivariate-choropleth-map/).
- Kevin Wright, [Bivariate choropleth maps, vignette for the pals package](https://cran.csail.mit.edu/web/packages/pals/vignettes/bivariate_choropleths.html).
