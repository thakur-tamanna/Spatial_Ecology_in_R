# Code to develop bivariate mapping
library(terra)
library(imageRy)
library(biscale)
library(im.bivariate)
library(cowplot)


# Import the set
sent <- im.import("sentinel.png")

# Bivariate mapping
im.bivariate(sent[[1]], sent[[2]], xlab="NIR", ylab= "red")
# Pairs with bivariatemaps
# caution: slow function
source("https://raw.githubusercontent.com/ducciorocchini/imageRy/main/R/im.pairs.R")
im.pairs(sent)


