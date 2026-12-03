# Code for hexagon binning graphs

# Packages
# install.packages("hexbin") # install the package from the CRAN (Comprehensive R Archive Network)
library(hexbin)
library(terra)
library(imageRy)
library(ggplot2)
library(viridis)

# Set working directory to export the final product

setwd("/Users/tamanna")
getwd()
# Importing data
# Way 1: prof's way 
im.list()
sentdol <- im.import("sentinel.dolomites")


# Way B: import the 4 bands one by one, then stack them
b2 <- im.import("sentinel.dolomites.b2.tif")
b3 <- im.import("sentinel.dolomites.b3.tif")
b4 <- im.import("sentinel.dolomites.b4.tif")
b8 <- im.import("sentinel.dolomites.b8.tif")
sentdol <- c(b2, b3, b4, b8)

n <- ncell(sentdol)
l <- nlyr(sentdol)
n*l

# Check: should print 4
nlyr(sentdol)

# Name the layers (b2 = blue, b3 = green, b4 = red, b8 = NIR)
names(sentdol) <- c("blue", "green", "red", "NIR")

# Number of cells, number of layers, total values
n <- ncell(sentdol)
l <- nlyr(sentdol)
n*l

# Common plot
plot(sentdol[[1]], sentdol[[2]])
plot(sentdol[[1]], sentdol[[4]])

# Passing data to a dataframe
blue <- as.data.frame(sentdol[[1]])
NIR <- as.data.frame(sentdol[[4]])
# Common plot
plot(sentdol[[1]], sentdol[[2]])
plot(sentdol[[1]], sentdol[[4]])

# PAssing data to a dataframe
blue <- as.data.frame(sentdol[[1]])
NIR <- as.data.frame(sentdol[[4]])

# Checking the set
head(blue)
head(NIR)

# Hexagon binning
hb <- hexbin(blue[[1]], NIR[[1]])
plot(hb)

# Change the no. of bins
hb <- hexbin(blue[[1]], NIR[[1]], xbins= 1000)
plot(hb)

# Using ggplot2 to create hexagon binning 
rn <- data.frame(x=rnorm(10000), y= rnorm(10000))


# Checking the dataset
pairs(rn)
hist(rn$x)
hist(rn$y)
head(rn)

# Applying the ggplot() function
# Common ggplot plot
ggplot(rn, aes(x=x, y=y))+
geom_hex() +
coord_fixed()

# hexagon binning plot
ggplot(rn, aes(x=x, y=y)) +
  geom_hex() +
  coord_fixed()

# Changing the legend
ggplot(rn, aes(x=x, y=y)) +
  geom_hex() +
  coord_fixed() +
  scale_fill_viridis(option="mako")

# Changing the direction of colours

ggplot(rn, aes(x=x, y=y)) +
  geom_hex() +
  coord_fixed() +
  scale_fill_viridis(option="mako", direction= -1)

# Export the plot
jpeg("hexagons.jpg")
print(
  ggplot(rn, aes(x=x, y=y)) +
    geom_hex() +
    coord_fixed() +
    scale_fill_viridis(option="mako", direction= -1)
)
dev.off()
                    
