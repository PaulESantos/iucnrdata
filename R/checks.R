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
      return(NA_character_)
    }
    fecha_match <- regmatches(fecha_texto, regexpr("\\d{4}-\\d{2}-\\d{2}", fecha_texto))
    if (length(fecha_match) == 0) {
      return(NA_character_)
    }
    as.Date(fecha_match, format = "%Y-%m-%d")
  }

  pkg_info <- utils::packageDescription("iucnrdata")
  version <- pkg_info$Version
  version_date <- extraer_fecha(pkg_info$Packaged)

  if (long && !is.na(version_date)) {
    paste0("Version ", version, " (", version_date, ")")
  } else {
    version
  }
}

#' Read the installed GBIF snapshot metadata offline
#' @return A named list of provenance fields.
#' @export
iucn_snapshot <- function() {
  as.list(read.dcf(system.file("snapshot.dcf", package = "iucnrdata",
                               mustWork = TRUE))[1, ])
}

#' Look up the Red List version in the GBIF citation
#' @return A version string or NA if unavailable.
#' @export
get_iucn_version <- function() {
  url <- "https://api.gbif.org/v1/dataset/19491596-35ae-4a91-9a98-85cf505f1bd3"
  tryCatch({
    record <- suppressWarnings(jsonlite::fromJSON(url))
    extract_version(record$citation$text)
  }, error = function(e) NA_character_)
}

#' Compare the installed snapshot with GBIF online
#' @param silent Suppress mismatch warnings.
#' @return Invisibly, TRUE for a match, FALSE for a difference or NA if unknown.
#' @export
iucn_check_version <- function(silent = FALSE) {
  latest <- get_iucn_version()
  local <- paste("Version", iucn_snapshot()$Version)
  if (!silent && isFALSE(local == latest)) {
    cli::cli_warn("Installed GBIF snapshot is {local}. GBIF reports {latest}.")
  }
  invisible(local == latest)
}
