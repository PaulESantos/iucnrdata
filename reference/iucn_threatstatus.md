# IUCN Red List Threat Status Dataset from GBIF (Darwin Core Archive)

IUCN Red List conservation category (`threatStatus`), assessment
locality scope, occurrence status, and citation metadata for taxa in the
IUCN Red List of Threatened Species, derived from the GBIF Darwin Core
Archive distribution extension (`distribution.txt`). Note that specific
country-level spatial distribution data is not present in this GBIF
release.

## Usage

``` r
data(iucn_threatstatus)
```

## Format

A tibble with 178,011 rows and 5 columns:

- taxonID:

  Character. Foreign key linking the assessment record to
  `iucn_taxon$taxonID`.

- locality:

  Character. Geographic scope of the assessment (e.g., "Global").

- source:

  Character. Citation or source reference for the IUCN Red List
  assessment.

- threatStatus:

  Character. IUCN Red List conservation category (e.g., "Critically
  Endangered", "Endangered", "Vulnerable", "Near Threatened", "Least
  Concern", "Data Deficient", "Extinct").

- occurrenceStatus:

  Character. Status of occurrence (e.g., "Present", "Absent").

## Source

International Union for Conservation of Nature (IUCN) hosted on GBIF.

Dataset Information:

- Title: The IUCN Red List of Threatened Species (Distribution
  Extension)

- Publisher: International Union for Conservation of Nature (IUCN)

- License: Creative Commons Attribution 4.0 International
  (<https://creativecommons.org/licenses/by/4.0/legalcode>)

- DOI: <https://doi.org/10.15468/0qnb58>

- GBIF Dataset URL:
  <https://www.gbif.org/dataset/19491596-35ae-4a91-9a98-85cf505f1bd3>

## References

International Union for Conservation of Nature (2026). The IUCN Red List
of Threatened Species. Version 2026-1. Hosted by GBIF Secretariat.
https://doi.org/10.15468/0qnb58 accessed via GBIF.org.

## Examples

``` r
data(iucn_threatstatus)
head(iucn_threatstatus)
#> # A tibble: 6 × 5
#>   taxonID locality source                          threatStatus occurrenceStatus
#>   <chr>   <chr>    <chr>                           <chr>        <chr>           
#> 1 133722  Global   Thomas, P., Nguyen, T.H., Phan… Endangered   Present         
#> 2 158019  Global   Beentje, H.J., Gereau, R.E., H… Endangered   Present         
#> 3 158236  Global   Contu, S. & IUCN SSC East Afri… Least Conce… Present         
#> 4 158275  Global   IUCN SSC East African Plants R… Least Conce… Present         
#> 5 162229  Global   Mifsud, S. 2018. Ophrys melite… Least Conce… Present         
#> 6 163990  Global   Lansdown, R.V. 2013. Eleochari… Least Conce… Present         
```
