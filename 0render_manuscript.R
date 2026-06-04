# render manuscript
# install.packages("quarto")

library(withr)
library(quarto)
source("paths.R")

# file paths
src_dir <- file.path(PROJECT_ROOT, "_manuscript")
dest_dir <- file.path(OUTPUTS, "manuscript")

# render the manuscript (Word)
quarto::quarto_render(
  input = file.path(PROJECT_ROOT, "5manuscript.qmd"),
  output_format = "docx"
)

# Render Table 1 (PDF)
quarto::quarto_render(
  input = file.path(PROJECT_ROOT, "6table1.qmd"),
  output_format = "pdf"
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
