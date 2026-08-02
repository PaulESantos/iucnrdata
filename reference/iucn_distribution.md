# IUCN Red List Distribution and Threat Status Dataset from GBIF (Darwin Core Archive)

Geographic distribution, IUCN Red List category (`threatStatus`),
locality, establishment means, occurrence status, and citation metadata
for taxa in the IUCN Red List of Threatened Species, derived from the
GBIF Darwin Core Archive distribution extension (`distribution.txt`).
Column names preserve the Darwin Core terms defined in `meta.xml`.

## Usage

``` r
data(iucn_distribution)
```

## Format

A tibble with 178,011 rows and 7 columns:

- taxonID:

  Character. Foreign key linking the distribution record to
  `iucn_taxon$taxonID`.

- countryCode:

  Character. Two-letter ISO country code if applicable.

- locality:

  Character. Geographic scope of the assessment (e.g., "Global").

- source:

  Character. Citation or source reference for the distribution
  assessment.

- establishmentMeans:

  Character. Origin or establishment means in the locality.

- threatStatus:

  Character. IUCN Red List conservation category (e.g., "Critically
  Endangered", "Endangered", "Vulnerable", "Near Threatened", "Least
  Concern", "Data Deficient", "Extinct").

- occurrenceStatus:

  Character. Status of occurrence (e.g., "Present").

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
data(iucn_distribution)
head(iucn_distribution)
#> # A tibble: 6 × 7
#>   taxonID countryCode locality source            establishmentMeans threatStatus
#>   <chr>   <chr>       <chr>    <chr>             <chr>              <chr>       
#> 1 133722  NA          Global   Thomas, P., Nguy… NA                 Endangered  
#> 2 158019  NA          Global   Beentje, H.J., G… NA                 Endangered  
#> 3 158236  NA          Global   Contu, S. & IUCN… NA                 Least Conce…
#> 4 158275  NA          Global   IUCN SSC East Af… NA                 Least Conce…
#> 5 162229  NA          Global   Mifsud, S. 2018.… NA                 Least Conce…
#> 6 163990  NA          Global   Lansdown, R.V. 2… NA                 Least Conce…
#> # ℹ 1 more variable: occurrenceStatus <chr>
```
