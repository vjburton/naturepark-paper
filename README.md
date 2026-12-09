# Mapping habitats and biodiversity in school grounds

This repository contains the code, data and supporting materials for a study investigating habitat composition and potential biodiversity within school grounds in England.

## Repository structure

### Analysis workflow

The files are numbered in the order of the analysis workflow.

| File | Description |
|------|-------------|
| `1get_hab_data.ipynb` | Python notebook for extracting and processing spatial and habitat data |
| `2predicts_habitat_modelling.qmd` | Biodiversity modelling using PREDICTS data |
| `3calc_nenp_habitats.qmd` | Calculation of school-level habitat and biodiversity metrics |
| `4manuscript.qmd` | Statistical analyses, figures and manuscript |
| `0render_manuscript.R` | Script for rendering the manuscript |

### Supporting files

| File | Description |
|------|-------------|
| `nenp_col.R` | Custom colour definitions |
| `_quarto.yml` | Quarto project configuration |
| `harvard-cite-them-right.csl` | Citation style |
| `inputs_needed.txt` | List of required input files |

### Directories

- `inputs/` - Input datasets used in the analyses.
- `outputs/` - Processed datasets and model outputs.
- `figs/` - Figures used in the manuscript.
- `manuscript/` - Rendered manuscript and associated figures.

## Data sources
The analysis draws on several datasets, including:

- National Education Nature Park habitat data

### School information
School information was obtained from the Department for Education's *Get Information about Schools* https://get-information-schools.service.gov.uk/. The dataset (`edubasealldata20261209.csv`) was downloaded 9 December 2026. Additional missing school addresses were identified manually from publicly available information and recorded in `inputs/manual_school_addresses.csv`.

### PREDICTS biodiversity data
Biodiversity data were obtained from the PREDICTS database (2016 release, version 1.1).

An extract was obtained in July 2026, restricted to the United Nations Western, Northern and Southern Europe subregions. The extracted dataset is stored as `inputs/NENP_PREDICTS_Europe.rds`.

**Original dataset:**

Lawrence Hudson, T., Newbold, T., Contu, S., Hill, S. L. L., et al. (2023). *The 2016 release of the PREDICTS database V1.1* [Data set]. Natural History Museum. https://doi.org/10.5519/j4sh7e0w

- Additional spatial datasets used to characterise school grounds

Some datasets may require separate access or cannot be redistributed because of licensing restrictions.

## Reproducibility

The analysis workflow follows the numbered files listed above.

Some stages require access to external datasets or services.
Where possible, processed data are provided to enable subsequent analyses to be reproduced without repeating the original data extraction.

The date of data extraction from ArcGIS Online is recorded in `outputs/data_extraction_date.txt`.

## Software

The analysis uses:

- Python
- R
- Quarto

Package dependencies and software versions will be documented here.

## Citation

To be added following publication.

## Licence

