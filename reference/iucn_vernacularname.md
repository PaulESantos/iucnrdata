# Vernacular (Common) Names Data from GBIF (Darwin Core Archive)

Vernacular (common) names for taxa in the IUCN Red List of Threatened
Species, derived from the GBIF Darwin Core Archive vernacular names
extension (`vernacularname.txt`). Column names preserve the Darwin Core
and GBIF terms defined in `meta.xml`.

## Usage

``` r
data(iucn_vernacularname)
```

## Format

A tibble with 182,200 rows and 4 variables:

- taxonID:

  `character`. Foreign key linking the vernacular name to
  `iucn_taxon$taxonID`.

- language:

  `character`. Language code of the common name (e.g., "eng", "fra",
  "spa").

- vernacularName:

  `character`. Vernacular or common name of the taxon.

- isPreferredName:

  `logical`. `TRUE` if the name is designated as the preferred
  vernacular name, `FALSE` otherwise.

## Source

International Union for Conservation of Nature (IUCN) hosted on GBIF.

Dataset Information:

- Title: The IUCN Red List of Threatened Species (Vernacular Names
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
data(iucn_vernacularname)
head(iucn_vernacularname)
#> # A tibble: 6 × 4
#>   taxonID language vernacularName         isPreferredName
#>   <chr>   <chr>    <chr>                  <lgl>          
#> 1 162229  mlt      Brimba Sewda           FALSE          
#> 2 162229  eng      Maltse Spider Orchid   TRUE           
#> 3 163990  fra      Héléocharis des Marais FALSE          
#> 4 163990  eng      Common Spike-rush      TRUE           
#> 5 164022  ara      Shullekh               FALSE          
#> 6 164022  eng      Southern Cut Grass     TRUE           
```
