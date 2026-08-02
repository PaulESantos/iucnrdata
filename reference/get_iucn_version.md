# Get IUCN Red List Version Online

Retrieves the current version of the IUCN Red List from its official
citation information webpage.

## Usage

``` r
get_iucn_version()
```

## Value

A character string representing the current online version of the IUCN
Red List (e.g. `"Version 2026-1"`), or `"Version not found"` if the
version cannot be located on the webpage.

## Examples

``` r
if (FALSE) { # \dontrun{
version <- get_iucn_version()
print(version)
} # }
```
