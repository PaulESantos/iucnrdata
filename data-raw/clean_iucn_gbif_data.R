library(data.table)
library(tidyverse)

# Clean and build package datasets from the IUCN GBIF Darwin Core Archive.
# The column order follows darwin-core-gbif/meta.xml.

source("R/get_gbif_data.R")

dwc_dir <- "darwin-core-gbif"

if (!dir.exists(dwc_dir)) {
  dwc_dir <- download_iucn_gbif(dest_dir = dwc_dir, overwrite = TRUE)
}

iucn_gbif <- process_iucn_gbif(dwc_dir)

iucn_taxon <- iucn_gbif$iucn_taxon
iucn_distribution <- iucn_gbif$iucn_distribution
iucn_vernacularname <- iucn_gbif$iucn_vernacularname

usethis::use_data(iucn_taxon, overwrite = TRUE, compress = "xz")
usethis::use_data(iucn_distribution, overwrite = TRUE, compress = "xz")
usethis::use_data(iucn_vernacularname, overwrite = TRUE, compress = "xz")

# Legacy IUCN API export: common names 2024-2.
# Kept here so the historical dataset can be rebuilt when the CSV is available.
if (file.exists("2024-2/common_names.csv")) {
  common_names_2024_v2 <- arrow::read_csv_arrow("2024-2/common_names.csv") |>
    janitor::clean_names()

  usethis::use_data(common_names_2024_v2,
                    overwrite = TRUE,
                    compress = "xz")
}
