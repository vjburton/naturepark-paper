# ---- paths.R ----

# Detect Windows username
USER <- Sys.info()[["user"]]

# Define SharePoint roots for each machine
if (USER == "victb") {
  SHAREPOINT_ROOT <- "C:/Users/victb/Natural History Museum/Education Nature Park Programme - Documents/Community Science incl digital tools"
} else if (USER == "vburt") {
  SHAREPOINT_ROOT <- "C:/Users/vburt/Natural History Museum/Education Nature Park Programme - Documents/Community Science incl digital tools"
} else {
  stop(sprintf("Unknown user '%s' — cannot determine SharePoint root", USER))
}

# Project-specific folder
PROJECT_ROOT <- file.path(
  SHAREPOINT_ROOT,
  "5. Research planning and data analysis",
  "NENP_habitat_analysis"
)

# Inputs and outputs
INPUTS  <- file.path(PROJECT_ROOT, "inputs")
OUTPUTS <- file.path(PROJECT_ROOT, "outputs")
