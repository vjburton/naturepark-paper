library(withr)
library(quarto)
source("paths.R")

# file paths
src_dir <- file.path(PROJECT_ROOT, "_manuscript")
dest_dir <- file.path(OUTPUTS, "manuscript")

# render the manuscript (Word)
quarto::quarto_render(
  input = file.path(PROJECT_ROOT, "5manuscript.qmd"),
  metadata = list(
  bibliography = file.path(INPUTS, "NaturePark.bib"),
  output_file = "NENP_habitat_mapping_manuscript.docx",  # name of the Word document
  output_format = "docx"
))

# Render Table 1 (PDF)
quarto::quarto_render(
  input = file.path(PROJECT_ROOT, "6crosswalk_tab.qmd"),
  output_format = "pdf",
  output_file = "crosswalk_tab.pdf",   # name of the PDF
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
