# ---- paths.R ----

#install.packages("here")
library(here)

PROJECT_ROOT <- here::here()

# Detect Windows username
USER <- Sys.info()[["user"]]

# Define SharePoint roots for each machine

if (USER == "victb") {
  SHAREPOINT_ROOT <- "C:/Users/victb/Natural History Museum/Education Nature Park Programme - Documents/Community Science incl digital tools/5. Research planning and data analysis/NENP_habitat_analysis"
} else if (USER == "vburt") {
  SHAREPOINT_ROOT <- "C:/Users/vburt/Natural History Museum/Education Nature Park Programme - Documents/Community Science incl digital tools/5. Research planning and data analysis/NENP_habitat_analysis"
} else {
  stop(sprintf("Unknown user '%s'", USER))
}


# Inputs and outputs
INPUTS  <- file.path(SHAREPOINT_ROOT, "inputs")
OUTPUTS <- file.path(SHAREPOINT_ROOT, "outputs")
