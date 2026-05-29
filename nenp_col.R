library(ggplot2)
library(scales)
library(ggpubr)

nenp_all <-c(
  "holly" = "#132F1E",
  "ivy" = "#335945",
  "conifer" = "#657627",
  "grass" = "#849931",
  "daffodil" = "#E7AE3F",
  "butterfly" = "#C87D2C",
  "bark" = "#945528",
  "poppy" = "#BD4C19",
  "stone" = "#AABCBC",
  "cornflower" = "#337796",
  "cloud" = "#F9F6F1"
)

show_col(nenp_all)

# this function extracts hex codes from this vector
nenp_cols <- function(...) {
  cols <- c(...)
  if (is.null(cols))
    return (nenp_all)
  nenp_all[cols]
}

# use this function to combine colours into different combinations
nenp_pals <-list(
  "greens" = nenp_cols("holly", "ivy", "conifer", "grass"),
  "browns" = nenp_cols("daffodil", "bark", "poppy", "butterfly"),
  # colours designed for dark text
  "lights" = nenp_cols("grass", "daffodil", "bark", "stone", "cloud"),
  # colours designed for light text
  "darks" = nenp_cols("holly", "ivy", "conifer", "butterfly", "cornflower", "poppy"),
  "all" = nenp_cols("holly","ivy","conifer","grass","daffodil","butterfly","bark","poppy",
   "stone","cornflower", "cloud")
)

# this function accesses and interpolates the colours, default is all colours
make_nenp_pals <- function(palette = "all", reverse = FALSE, ...) {
  pal <- nenp_pals[[palette]]
  if (reverse) pal <- rev(pal)
  colorRampPalette(pal, ...)
}

# custom scales for ggplot

scale_color_nenp <- function(palette = "all", discrete = TRUE, reverse = FALSE, ...) {
  pal <- make_nenp_pals(palette = palette, reverse = reverse)
  
  if (discrete) {
    discrete_scale("colour", paste0("nenp_", palette), palette = pal, ...)
  } else {
    scale_color_gradientn(colours = pal(256), ...)
  }
}


scale_fill_nenp <- function(palette = "all", discrete = TRUE, reverse = FALSE, ...) {
  pal <- make_nenp_pals(palette = palette, reverse = reverse)
  
  if (discrete) {
    discrete_scale("fill", paste0("nenp_", palette), palette = pal, ...)
  } else {
    scale_fill_gradientn(colours = pal(256), ...)
  }
}
