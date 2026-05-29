# render manuscript
# install.packages("quarto")


library(withr)
source("paths.R")

# Ensure output folder exists

if (!dir.exists(OUTPUTS)) {
  dir.create(OUTPUTS, recursive = TRUE)
}
# render the manuscript
with_dir(PROJECT_ROOT, {
  system("quarto render manuscript.qmd --to docx")
})
# copy the rendered manuscript to the outputs folder
file.copy(
  file.path(PROJECT_ROOT, "manuscript.docx"),
  file.path(OUTPUTS, "manuscript", "manuscript.docx"),
  overwrite = TRUE
)
