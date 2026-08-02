# IUCN Red List Taxonomy Dataset from GBIF (Darwin Core Archive)

Complete taxonomic classification, authorship, rank, taxonomic status
(`accepted` or `synonym`), and bibliographic citation for taxa in the
IUCN Red List of Threatened Species, derived from the GBIF Darwin Core
Archive core file (`taxon.txt`). Column names preserve the Darwin Core
terms defined in `meta.xml`.

## Usage

``` r
data(iucn_taxon)
```

## Format

A tibble with 310,544 rows and 16 columns:

- taxonID:

  Character. Unique taxon identifier.

- scientificName:

  Character. Full scientific name of the taxon with authorship.

- kingdom:

  Character. Kingdom classification.

- phylum:

  Character. Phylum classification.

- class:

  Character. Class classification.

- order:

  Character. Order classification.

- family:

  Character. Family classification.

- genus:

  Character. Genus name.

- specificEpithet:

  Character. Specific epithet of the species.

- scientificNameAuthorship:

  Character. Taxonomic authority who described the taxon.

- taxonRank:

  Character. Rank of the taxon (e.g., "species", "subspecies").

- infraspecificEpithet:

  Character. Infraspecific epithet if applicable.

- taxonomicStatus:

  Character. Status of the taxon name ("accepted" or "synonym").

- acceptedNameUsageID:

  Character. ID of the accepted name if the row represents a synonym.

- bibliographicCitation:

  Character. Complete bibliographic citation for the individual species
  assessment.

- references:

  Character. URL link to the official IUCN Red List species page.

## Source

International Union for Conservation of Nature (IUCN) hosted on GBIF.

Dataset Information:

- Title: The IUCN Red List of Threatened Species (Taxon Core)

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
data(iucn_taxon)
head(iucn_taxon)
#> # A tibble: 6 × 16
#>   taxonID scientificName kingdom phylum class order family genus specificEpithet
#>   <chr>   <chr>          <chr>   <chr>  <chr> <chr> <chr>  <chr> <chr>          
#> 1 133722  Calocedrus ru… PLANTAE TRACH… PINO… PINA… CUPRE… Calo… rupestris      
#> 2 158019  Asparagus hum… PLANTAE TRACH… LILI… ASPA… ASPAR… Aspa… humilis        
#> 3 158236  Bulbostylis b… PLANTAE TRACH… LILI… POAL… CYPER… Bulb… boeckleriana   
#> 4 158236… Albigarrdia b… PLANTAE NA     NA    NA    NA     NA    NA             
#> 5 158236… Albigarrdia b… PLANTAE NA     NA    NA    NA     NA    NA             
#> 6 158236… Scirpus boeck… PLANTAE NA     NA    NA    NA     NA    NA             
#> # ℹ 7 more variables: scientificNameAuthorship <chr>, taxonRank <chr>,
#> #   infraspecificEpithet <chr>, taxonomicStatus <chr>,
#> #   acceptedNameUsageID <chr>, bibliographicCitation <chr>, references <chr>
```
