# Mapping habitats and biodiversity in school grounds

This repository contains the code, data and supporting materials associated with the manuscript *A national assessment of the habitat composition and biodiversity of school grounds*.

## Authors and affiliations

**Manuscript authors:**

Victoria J. Burton¹*, Giuliana Sinclair¹, Alexa Varah¹,
Michael J. O. Pocock², Andy Purvis¹, Lucy D. Robinson¹

¹ Natural History Museum, London, SW7 5BD, UK

² UK Centre for Ecology & Hydrology, Wallingford, OX10 8BB, UK

*Corresponding author: v.burton@nhm.ac.uk*

**Code and analysis:** Victoria J. Burton

## Repository structure

### Analysis workflow

The files are numbered in the order of the analysis workflow.

| File | Description |
|------|-------------|
| `1get_hab_data.ipynb` | Spatial data processing - Python notebook documenting the extraction and processing of spatial and habitat data. Provided for methodological transparency rather than execution. |
| `2predicts_habitat_modelling.qmd` | Biodiversity modelling using PREDICTS data |
| `3calc_nenp_habitats.qmd` | Estimating biodiversity based on habitat - calculation of school-level habitat and biodiversity metrics |
| `4manuscript.qmd` | Modelling of biodiversity potential in school grounds, figures and manuscript |
| `5render_manuscript.R` | Script for rendering the manuscript |

### Supporting files

| File | Description |
|------|-------------|
| `nenp_col.R` | Custom colour definitions |
| `_quarto.yml` | Quarto project configuration |
| `harvard-cite-them-right.csl` | Citation style |
| `environment.yml` | Python Conda environment and package dependencies |
| `R_session_info.txt` | R version and loaded package versions |
| `LICENSE` | MIT licence for the repository's original code |

### Directories

- `inputs/` - Input datasets used in the analyses.
- `outputs/` - Processed datasets and model outputs.
- `figs/` - Figures used in the manuscript.
- `manuscript/` - Rendered manuscript and associated figures.

## Data sources

### National Education Nature Park habitat data
Habitat mapping data were obtained from the [National Education Nature Park Data Portal](https://dataportal-dfenaturepark.hub.arcgis.com/). Data were extracted on 8 December 2026. As the Nature Park dataset is continually updated, subsequent downloads may differ from the data used in this study.

The processed data used in the analyses are provided in:
- `outputs/Site_Data.gpkg`
- `outputs/NENP_data_clean.csv`

The extraction and processing methods are documented in `1get_hab_data.ipynb`, which is provided for methodological transparency rather than execution.

### School information
School information was obtained from the Department for Education's [Get Information about Schools](https://get-information-schools.service.gov.uk/).

The dataset (`edubasealldata20261209.csv`) was downloaded on 9 December 2026.

This dataset is not distributed with the repository. To reproduce the analysis, users must download the data from the source above and save the file in the `inputs/` directory as `edubasealldata20261209.csv`. 

Additional missing school addresses were identified manually from publicly available information and recorded in `inputs/manual_school_addresses.csv`.

### PREDICTS biodiversity data
Biodiversity data were obtained from the PREDICTS database (2016 release, version 1.1). An extract was obtained in July 2026, restricted to the United Nations Western, Northern and Southern Europe subregions. The extracted dataset is stored as `inputs/NENP_PREDICTS_Europe.rds`. Bibliographical information on the sources is stored in `inputs/PREDICTS_NENP_bib.rds`

**Original dataset:**
Lawrence Hudson, T., Newbold, T., Contu, S., Hill, S. L. L., et al. (2023). *The 2016 release of the PREDICTS database V1.1* [Data set]. Natural History Museum. https://doi.org/10.5519/j4sh7e0w

### Additional spatial datasets
The following spatial datasets were used in the processing of Nature Park habitat data:

- **Building footprints:** Ordnance Survey (2026).
- **Rural Urban Classification:** Office for National
  Statistics (2026).
- **Tree canopy cover:** Bluesky National Tree Map™ (2021).

National Education Nature Park data are available under Creative Commons CC0 1.0, while Ordnance Survey and Office for National Statistics data are available under the Open Government Licence v3.0.

Access to the Bluesky National Tree Map™ is subject to the provider's licensing terms.

These datasets were used in the processing documented in `1get_hab_data.ipynb`. The original spatial datasets are not distributed with this repository.

## Analysis outputs
The `outputs/` directory contains intermediate datasets, model results and summary tables generated during the analysis.

### PREDICTS biodiversity modelling
2predicts_habitat_modelling.qmd fits biodiversity models using PREDICTS data and generates model outputs and habitat-level taxon richness estimates (outputs/predicts_richness_vals.csv).

### Habitat biodiversity calculations
`3calc_nenp_habitats.qmd` combines habitat-based biodiversity estimates derived from PREDICTS modelling and Phillips et al. (2017) with Nature Park habitat data to estimate biodiversity potential across educational sites.

The resulting datasets are:

- `outputs/site_biodiv.rds` - Site-level biodiversity estimates.
- `outputs/site_data_with_polygon_richness.rds` - Polygon-level
  biodiversity estimates.

### Manuscript
`4manuscript.qmd` contains the statistical analyses of biodiversity potential in school grounds and generates the manuscript, figures and appendices.

## Software and dependencies
The analyses were conducted using Python, R and Quarto.

- **Python:** Package dependencies and versions are documented in `environment.yml`.
- **R:** R version and loaded package versions are documented in `R_session_info.txt`.
- **Quarto:** Version 1.9.38 was used to execute the analyses and render the manuscript.

The Python environment can be recreated using:

    conda env create -f environment.yml

## Running the analysis

The analysis follows the numbered workflow described above.

The initial spatial data extraction (`1get_hab_data.ipynb`) is provided for methodological transparency and is not intended to be rerun. Some required inputs are not publicly available, and the National Education Nature Park data are continually updated. Consequently, rerunning the  xtraction would not necessarily reproduce the dataset used in this study. The original extraction date is recorded in `outputs/sata_extraction_date.txt`.

To reproduce the subsequent analyses:

1. Set up the required R environment.
2. Obtain any additional input datasets described under Data sources.
3. Run `2predicts_habitat_modelling.qmd`.
4. Run `3calc_nenp_habitats.qmd`.
5. Run `5render_manuscript.R` to generate the manuscript.

The processed Nature Park datasets are provided in the `outputs/` directory.

## Citation
To be added following publication.

## Licence
The code in this repository is released under the [MIT Licence](https://opensource.org/licenses/MIT).

National Education Nature Park data are available under Creative Commons [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/deed.en).

Other datasets remain subject to their respective licensing terms, as described in the Data sources section.