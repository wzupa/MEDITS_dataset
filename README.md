# MEDITS dataset

| Field | Value |
|--------|--------|
| Author | Walter Zupa |
| Email | zupa@fondazionecoispa.org |
| Version | 0.1.1 |
| Last updated | 2026-06-11 |

## Overview

The MEDITS survey is an international standardized bottom trawl survey carried out across the Mediterranean Sea to monitor demersal species ([Bertrand et al., 2002](https://doi.org/10.3989/scimar.2002.66s29), [Spedicato et al., 2019](https://doi.org/10.3989/scimar.04915.11X). ). It provides harmonized data on species occurrence, abundance, biomass, size structure and sexual maturity, collected through a common sampling protocol across Geographical Sub-Areas and depth strata. Because of its broad spatial coverage, long temporal consistency, and standardized methodology, MEDITS represents a key data source for analysing spatial and temporal patterns in demersal biodiversity. Here, MEDITS data are used as the biological basis for species distribution modelling, allowing species-environment relationships to be estimated and mapped across the study area.

This repository contains a MEDITS dataset provided by the JRC Data Catalogue in the format of the DG MARE Mediterranean and Black Sea data call ([European Commission, Joint Research Centre, 2026](https://doi.org/10.2905/JRC.6Q57KS8)). In order to use a series of tools provided by available libraries developed to work on MEDITS data, such as `RoME` and `BioIndex`, the original format was converted into MEDITS format. Additionally, the repository includes scripts to merge haul and biological information and to extract monthly environmental covariates at haul level.

The workflow is organized around three main tables:

- `TA`: haul-level sampling information
- `TB`: catch information by species and haul
- `TC`: aggregated individual biological information

Environmental covariates are extracted from precomputed monthly raster bricks stored as `.rds` files and matched to each haul using year, month, and haul coordinates.

The executable workflow and the analysis output are provided in [`MEDITS_case_study.Rmd`](https://github.com/wzupa/MEDITS_dataset/blob/main/MEDITS_case_study.Rmd) and in the compiled HTML report.

## Data description

The input dataset is stored in the DG MARE Mediterranean and Black Sea data call format and converted into MEDITS format using a dedicated conversion script.

## Key variables

The MEDITS data used for species distribution modelling are mainly derived from three standard exchange files ([MEDITS Handbook, 2017](https://www.sibm.it/MEDITS%202011/docs/Medits_Handbook_2017_version_9_5-60417r.pdf)): `TA`, `TB` and `TC`. The `TA` file provides haul-level information, including spatial coordinates, timing, depth, distance covered and gear geometry. The `TB` file provides catch information by haul and species, including taxonomic codes, total abundance, biomass and sex-disaggregated counts. The `TC` file provides length-frequency and aggregated biological information, allowing the size structure of populations to be represented in the modelling workflow.

### TA file: haul characteristics

| Variable | Unit | Description |
|---|---:|---|
| `TYPE_OF_FILE` | - | Fixed value for each TX table |
| `COUNTRY` | - | ISO country code. |
| `AREA` | - | GFCM Geographical Sub-Area code. |
| `VESSEL` | - | MEDITS vessel code. |
| `GEAR` | - | MEDITS gear code. |
| `YEAR` | year | Year in which the haul was conducted. |
| `MONTH` | month | Calendar month of the haul. |
| `DAY` | day | Day of the month on which the haul was conducted. |
| `HAUL_NUMBER` | - | Sequential numerical haul identifier within each vessel and year. |
| `SHOOTING_TIME` | UTC time | Time at the beginning of the haul, recorded in UTC. |
| `SHOOTING_QUADRANT` | - | Coding of the geographic quadrants |
| `SHOOTING_LATITUDE` | degrees/minutes | MEDITS format for Latitude at the beginning of the haul. |
| `SHOOTING_LONGITUDE` | degrees/minutes | MEDITS format for Longitude at the beginning of the haul. |
| `SHOOTING_DEPTH` | m | Depth at the beginning of the haul, recorded at the trawl position. |
| `HAULING_TIME` | UTC time | Time at the end of the haul, recorded in UTC. |
| `HAULING_QUADRANT` | - | Coding of the geographic quadrants |
| `HAULING_LATITUDE` | degrees/minutes | MEDITS format for Latitude at the end of the haul. |
| `HAULING_LONGITUDE` | degrees/minutes |MEDITS format for Longitude at the end of the haul. |
| `HAULING_DEPTH` | m | Depth at the end of the haul, recorded at the trawl position. |
| `HAUL_DURATION` | minutes | Duration of the haul. |
| `VALIDITY` | - | Haul validity flag: valid or invalid. |
| `COURSE` | - | Indicates whether the haul track was rectilinear or not. |
| `DISTANCE` | m | Distance over ground covered during the haul. |
| `VERTICAL_OPENING` | dm | Vertical opening of the net. |
| `WING_OPENING` | dm | Horizontal opening of the net between the wings. |
| `GEOMETRICAL_PRECISION` | - | Indicates whether gear-geometry values were measured or estimated. |
| `BOTTOM_TEMPERATURE_BEGINNING` | C | Bottom temperature recorded at the beginning of the haul. |
| `BOTTOM_TEMPERATURE_END` | C | Bottom temperature recorded at the end of the haul. |
| `BOTTOM_SALINITY_BEGINNING` | ppt | Bottom salinity recorded at the beginning of the haul. |
| `BOTTOM_SALINITY_END` | ppt | Bottom salinity recorded at the end of the haul. |

### TB file: catches by haul

| Variable | Unit | Description |
|---|---:|---|
| `COUNTRY` | - | ISO country code. |
| `AREA` | - | GFCM Geographical Sub-Area code. |
| `VESSEL` | - | MEDITS vessel code. |
| `YEAR` | year | Year in which the haul was conducted. |
| `MONTH` | month | Calendar month of the haul. |
| `DAY` | day | Day of the month on which the haul was conducted. |
| `HAUL_NUMBER` | - | Sequential haul identifier within each vessel and year, used to link catch data to haul characteristics. |
| `FAUNISTIC_CATEGORY` | - | MEDITS faunistic category code. |
| `GENUS` | - | Genus code according to the MEDITS reference list. |
| `SPECIES` | - | Species code according to the MEDITS reference list. |
| `NAME_OF_THE_REFERENCE_LIST` | - | Reference taxonomic list used for the species coding. |
| `TOTAL_WEIGHT_IN_THE_HAUL` | g | Total catch weight of the species in the haul. |
| `TOTAL_NUMBER_IN_THE_HAUL` | number | Total number of individuals of the species caught in the haul. |
| `NB_OF_FEMALES` | number | Number of female individuals caught in the haul. |
| `NB_OF_MALES` | number | Number of male individuals caught in the haul. |
| `NB_OF_UNDETERMINED` | number | Number of individuals with undetermined or not determined sex. |

### TC file: length and aggregated biological parameters

| Variable | Unit | Description |
|---|---:|---|
| `COUNTRY` | - | ISO country code. |
| `AREA` | - | GFCM Geographical Sub-Area code. |
| `VESSEL` | - | MEDITS vessel code. |
| `YEAR` | year | Year in which the haul was conducted. |
| `MONTH` | month | Calendar month of the haul. |
| `DAY` | day | Day of the month on which the haul was conducted. |
| `HAUL_NUMBER` | - | Sequential haul identifier within each vessel and year, used to link length and biological data to haul characteristics. |
| `FAUNISTIC_CATEGORY` | - | MEDITS faunistic category code. |
| `GENUS` | - | Genus code according to the MEDITS reference list. |
| `SPECIES` | - | Species code according to the MEDITS reference list. |
| `LENGTH_CLASSES_CODE` | - | Code defining the type of length class: 1 mm, 0.5 cm or 1 cm. |
| `WEIGHT_OF_THE_FRACTION` | g | Weight of the catch fraction represented in the whole haul. |
| `WEIGHT_OF_THE_SAMPLE_MEASURED` | g | Weight of the sample measured for length, sex and maturity. |
| `SEX` | - | Sex category: male, female, indetermined or not determined. |
| `NO_OF_INDIVIDUAL_OF_THE_ABOVE_SEX_MEASURED` | number | Number of individuals of the specified sex measured in the sample. |
| `LENGTH_CLASS` | mm | Lower limit of the length class, used to describe population size structure. |
| `MATURITY` | - | Aggregated maturity stage code, when available. |
| `MATSUB` | - | Sub-maturity stage code, when available. |
| `NUMBER_OF_INDIVIDUALS_IN_THE_LENGTH_CLASS_AND_MATURITY_STAGE` | number | Number of individuals in each length class, sex and maturity stage combination. |

## MEDITS format and workflow

The input tables are initially stored in DG MARE Mediterranean and Black Sea data call and are converted into MEDITS format through a dedicated conversion script. After conversion, the workflow:

1. filters the data by year, month, and GSA
2. selects the target species
3. merges haul information with catch information
4. merges haul information with individual biological information
5. builds a haul-level dataset for environmental extraction

## Environmental covariates

A 10-years dataset of environmental variables was additionally provided to support the MEDITS data set. Environmental covariates are derived from Copernicus Marine reanalysis products for the Mediterranean Sea and are extracted at monthly resolution.

The physical variables used in this workflow come from the Mediterranean Sea Physics Reanalysis ([MEDSEA_MULTIYEAR_PHY_006_004](https://data.marine.copernicus.eu/product/MEDSEA_MULTIYEAR_PHY_006_004/description)), while the biogeochemical variables come from the Mediterranean Sea Biogeochemistry Reanalysis ([MEDSEA_MULTIYEAR_BGC_006_008](https://data.marine.copernicus.eu/product/MEDSEA_MULTIYEAR_BGC_006_008/description)).

The raster layers are precomputed and stored as `.rds` objects to make haul-level extraction faster and easier to reproduce.

## R software tools

### RoME
`RoME` ([Zupa et al., 2026a](https://cran.r-project.org/web/packages/RoME/index.html)) is recommended for checking the absence of errors because it supports systematic quality control on MEDITS exchange tables before the data are submitted to official datacalls and used in downstream analyses. The package helps identify inconsistencies, missing fields, invalid values, and table-level mismatches, so the user can validate and clean the dataset before preparing MEDITS-formatted outputs.

### BioIndex
`BioIndex` ([Zupa et al., 2026b](https://cran.r-project.org/web/packages/BioIndex/index.html))is used to merge haul-level and biological information and to support the extraction and analysis of MEDITS indicators from validated data. It provides tools for abundance and biomass summaries, demographic and biological indicators, spatial analyses, and graphical outputs at different aggregation levels, including haul, GSA, country, or combined strata.


## Reproducibility

The workflow relies on the following R packages:

- `here`
- `BioIndex`
- `dplyr`
- `terra`
- `ggplot2`
- `tidyr`

## Notes

Additional exploratory analyses can be added later without changing the main workflow described here.
