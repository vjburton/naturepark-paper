library(withr)
library(quarto)
source("paths.R")

# render the manuscript
quarto::quarto_render(
  input = "4manuscript.qmd",
  output_format = "pdf",
  output_file = "NENP_habitat_mapping_manuscript.pdf",
  metadata = list(
    bibliography = "inputs/NaturePark.bib"
  )
)