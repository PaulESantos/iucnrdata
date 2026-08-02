# View the Version of iucnrdata Available

Retrieves the package version and publication date for `iucnrdata`.

## Usage

``` r
iucnrdata_version(long = TRUE)
```

## Arguments

- long:

  Logical. Whether to return the version date alongside the version
  number. Default is `TRUE`.

## Value

A character string representing the package version (e.g. `"0.1.0"` or
`"Version 0.1.0 (2026-08-01)"`).

## Examples

``` r
iucnrdata_version()
#> [1] "Version 0.1.0 (2026-08-02)"
iucnrdata_version(long = FALSE)
#> [1] "0.1.0"
```
