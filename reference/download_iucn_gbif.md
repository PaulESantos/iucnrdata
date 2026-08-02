# Download IUCN Red List Darwin Core Archive from GBIF

Downloads the latest IUCN Red List dataset hosted on GBIF as a Darwin
Core Archive (DwC-A) ZIP file.

## Usage

``` r
download_iucn_gbif(
  dest_dir = tempdir(),
  overwrite = FALSE,
  url = "https://hosted-datasets.gbif.org/datasets/iucn/iucn-latest.zip"
)
```

## Arguments

- dest_dir:

  Character. Directory where the ZIP file and extracted contents will be
  saved. Defaults to a temporary directory
  [`tempdir()`](https://rdrr.io/r/base/tempfile.html).

- overwrite:

  Logical. Whether to overwrite existing downloaded zip files. Default
  is `FALSE`.

- url:

  Character. The download URL for the GBIF IUCN dataset ZIP. Defaults to
  `"https://hosted-datasets.gbif.org/datasets/iucn/iucn-latest.zip"`.

## Value

A character string representing the file path of the directory
containing the unzipped Darwin Core files.

## Details

Dataset Citation: IUCN (2026). The IUCN Red List of Threatened Species.
Version 2026-1. Hosted by GBIF Secretariat. DOI: 10.15468/0qnb58. URL:
https://www.gbif.org/dataset/19491596-35ae-4a91-9a98-85cf505f1bd3

## Examples

``` r
if (FALSE) { # \dontrun{
dwc_path <- download_iucn_gbif()
datasets <- process_iucn_gbif(dwc_path)
head(datasets$iucn_taxon)
} # }
```
