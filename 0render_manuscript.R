library(withr)
library(quarto)
source("paths.R")

# file paths
src_dir <- file.path(PROJECT_ROOT, "_manuscript")
dest_dir <- file.path(OUTPUTS, "manuscript")

# render the manuscript (Word)
quarto::quarto_render(
  input = file.path(PROJECT_ROOT, "4manuscript.qmd"),
  output_format = "docx",
  output_file = "NENP_habitat_mapping_manuscript.docx",
  metadata = list(
    bibliography = file.path(INPUTS, "NaturePark.bib")
  )
)

# Render appendix A
quarto::quarto_render(
  input = file.path(PROJECT_ROOT, "5appendixA.qmd"),
  output_format = "pdf",
  output_file = "NENP_habitat_mapping_appendix_A.pdf",   # name of the PDF
  )

# Render appendix B
quarto::quarto_render(
  input = file.path(PROJECT_ROOT, "5appendixB.qmd"),
  output_format = "pdf",
  output_file = "NENP_habitat_mapping_appendix_B.pdf",   # name of the PDF
  )

# -------------------------
# COPY FILES
# -------------------------

# create destination
dir.create(dest_dir, recursive = TRUE, showWarnings = FALSE)

# list all files inside _manuscript
files_to_copy <- list.files(src_dir, full.names = TRUE, recursive = TRUE)

# copy + capture success
ok <- file.copy(
  from = files_to_copy,
  to = dest_dir,
  recursive = TRUE,
  overwrite = TRUE
)

# check success
if (!all(ok)) stop("Some files failed to copy")
