#' Vernacular (Common) Names Data from GBIF (Darwin Core Archive)
#'
#' Vernacular (common) names for taxa in the IUCN Red List of Threatened
#' Species, derived from the GBIF Darwin Core Archive vernacular names
#' extension (`vernacularname.txt`). Column names preserve the Darwin Core and
#' GBIF terms defined in `meta.xml`.
#'
#' @format A tibble with 182,200 rows and 4 variables:
#' \describe{
#'   \item{taxonID}{\code{character}. Foreign key linking the vernacular name to `iucn_taxon$taxonID`.}
#'   \item{language}{\code{character}. Language code of the common name (e.g., "eng", "fra", "spa").}
#'   \item{vernacularName}{\code{character}. Vernacular or common name of the taxon.}
#'   \item{isPreferredName}{\code{logical}. `TRUE` if the name is designated as the preferred vernacular name, `FALSE` otherwise.}
#' }
#'
#' @source
#' International Union for Conservation of Nature (IUCN) hosted on GBIF.
#'
#' Dataset Information:
#' - Title: The IUCN Red List of Threatened Species (Vernacular Names Extension)
#' - Publisher: International Union for Conservation of Nature (IUCN)
#' - License: Creative Commons Attribution 4.0 International (\url{https://creativecommons.org/licenses/by/4.0/legalcode})
#' - DOI: \href{https://doi.org/10.15468/0qnb58}{https://doi.org/10.15468/0qnb58}
#' - GBIF Dataset URL: \url{https://www.gbif.org/dataset/19491596-35ae-4a91-9a98-85cf505f1bd3}
#'
#' @references
#' International Union for Conservation of Nature (2026). The IUCN Red List of Threatened Species. Version 2026-1.
#' Hosted by GBIF Secretariat. https://doi.org/10.15468/0qnb58 accessed via GBIF.org.
#'
#' @examples
#' data(iucn_vernacularname)
#' head(iucn_vernacularname)
#'
#' @docType data
#' @usage data(iucn_vernacularname)
#' @keywords datasets
"iucn_vernacularname"
