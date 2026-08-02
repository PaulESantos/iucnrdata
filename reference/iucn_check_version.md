# Check if the Packaged Version of iucnrdata is Up to Date

Compares the packaged dataset version string against the latest
published version on the official IUCN website.

## Usage

``` r
iucn_check_version(silent = FALSE)
```

## Arguments

- silent:

  Logical. If `TRUE`, suppresses warning messages when out of date.
  Default is `FALSE`.

## Value

Logical `TRUE` invisibly if up to date, `FALSE` if out of date.

## Examples

``` r
if (FALSE) { # \dontrun{
iucn_check_version()
} # }
```
