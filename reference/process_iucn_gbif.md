# Process IUCN Darwin Core Archive Data from GBIF into 3 Core Datasets

Reads Darwin Core text files (`taxon.txt`, `distribution.txt`,
`vernacularname.txt`) extracted from the GBIF IUCN archive into three
data frames using the column names defined by the archive `meta.xml`.
Note that `distribution.txt` is parsed into `iucn_threatstatus`,
retaining key fields (`threatStatus`, `source`, `locality`,
`occurrenceStatus`) while dropping empty country-level distribution
columns.

## Usage

``` r
process_iucn_gbif(dwc_dir)
```

## Arguments

- dwc_dir:

  Character. Path to the directory containing the unzipped GBIF Darwin
  Core text files (`taxon.txt`, `distribution.txt`,
  `vernacularname.txt`).

## Value

A named list containing three tibbles:

- iucn_taxon:

  A tibble with taxonomic classification, authorship, taxonomic status,
  and references.

- iucn_threatstatus:

  A tibble with IUCN Red List category (`threatStatus`), assessment
  citations, locality, and occurrence status.

- iucn_vernacularname:

  A tibble with vernacular names linked to `taxonID`, languages, and
  preferred name status.

## Examples

``` r
if (FALSE) { # \dontrun{
dwc_dir <- download_iucn_gbif()
gbif_data <- process_iucn_gbif(dwc_dir)
taxon <- gbif_data$iucn_taxon
threat_status <- gbif_data$iucn_threatstatus
vernacular <- gbif_data$iucn_vernacularname
} # }
```
