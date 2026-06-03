# render manuscript
# install.packages("quarto")

library(withr)
library(quarto)
source("paths.R")

# file paths
src <- file.path(PROJECT_ROOT, "_manuscript", "manuscript.docx")
dest <- file.path(OUTPUTS, "manuscript", "manuscript.docx")

# render the manuscript

quarto::quarto_render(
  input = file.path(PROJECT_ROOT, "manuscript.qmd"),
  output_format = "docx"
)


# copy the rendered manuscript to the outputs folder

dir.create(dirname(dest), recursive = TRUE, showWarnings = FALSE)
if (!file.exists(src)) {
  stop("Source file not found: ", src)
}
ok <- file.copy(src, dest, overwrite = TRUE)
if (!ok) stop("Copy failed")