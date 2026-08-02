#' View the Version of iucnrdata Available
#'
#' Retrieves the package version and publication date for `iucnrdata`.
#'
#' @param long Logical. Whether to return the version date alongside the version number. Default is `TRUE`.
#'
#' @return A character string representing the package version (e.g. `"0.1.0"` or `"Version 0.1.0 (2026-08-01)"`).
#' @importFrom utils packageDescription
#' @export
#'
#' @examples
#' iucnrdata_version()
#' iucnrdata_version(long = FALSE)
iucnrdata_version <- function(long = TRUE) {
  extraer_fecha <- function(fecha_texto) {
    if (is.null(fecha_texto) || is.na(fecha_texto)) {
      return(Sys.Date())
    }
    fecha_match <- regmatches(fecha_texto, regexpr("\\d{4}-\\d{2}-\\d{2}", fecha_texto))
    if (length(fecha_match) == 0) {
      return(Sys.Date())
    }
    as.Date(fecha_match, format = "%Y-%m-%d")
  }

  pkg_info <- utils::packageDescription("iucnrdata")
  version <- pkg_info$Version
  version_date <- extraer_fecha(pkg_info$Packaged)

  if (long) {
    paste0("Version ", version, " (", version_date, ")")
  } else {
    version
  }
}

#' Get IUCN Red List Version Online
#'
#' Retrieves the current version of the IUCN Red List from its official citation information webpage.
#'
#' @return A character string representing the current online version of the IUCN Red List (e.g. `"Version 2026-1"`),
#' or `"Version not found"` if the version cannot be located on the webpage.
#' @importFrom rvest read_html html_text
#' @importFrom stringr str_extract
#' @export
#'
#' @examples
#' \dontrun{
#' version <- get_iucn_version()
#' print(version)
#' }
get_iucn_version <- function() {
  url <- "https://www.iucnredlist.org/about/citationinfo"
  tryCatch(
    {
      html <- rvest::read_html(url)
      page_text <- rvest::html_text(html)
      version <- stringr::str_extract(page_text, "Version \\d{4}-\\d+")

      if (!is.na(version)) {
        return(version)
      } else {
        return("Version not found")
      }
    },
    error = function(e) {
      return("Version not found")
    }
  )
}

#' Check if the Packaged Version of iucnrdata is Up to Date
#'
#' Compares the packaged dataset version string against the latest published version on the official IUCN website.
#'
#' @param silent Logical. If `TRUE`, suppresses warning messages when out of date. Default is `FALSE`.
#'
#' @return Logical `TRUE` invisibly if up to date, `FALSE` if out of date.
#' @importFrom cli cli_warn
#' @export
#'
#' @examples
#' \dontrun{
#' iucn_check_version()
#' }
iucn_check_version <- function(silent = FALSE) {
  iucn_version <- get_iucn_version()
  current_version <- "Version 2026-1"

  up_to_date <- trimws(tolower(iucn_version)) == trimws(tolower(current_version))

  if (!silent && !up_to_date && iucn_version != "Version not found") {
    cli::cli_warn(c(
      "iucnrdata is not the most recent version!",
      "x" = "Current version in package: {.val {current_version}}",
      "!" = "Latest version on IUCN website: {.val {iucn_version}}"
    ))
  }

  invisible(up_to_date)
}
