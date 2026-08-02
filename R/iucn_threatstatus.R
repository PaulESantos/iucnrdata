#' IUCN Red List Threat Status Dataset from GBIF (Darwin Core Archive)
#'
#' IUCN Red List conservation category (`threatStatus`), assessment locality
#' scope, occurrence status, and citation metadata for taxa in the IUCN Red
#' List of Threatened Species, derived from the GBIF Darwin Core Archive
#' distribution extension (`distribution.txt`). Note that specific country-level
#' spatial distribution data is not present in this GBIF release.
#'
#' @format A tibble with 178,011 rows and 5 columns:
#' \describe{
#'   \item{taxonID}{Character. Foreign key linking the assessment record to `iucn_taxon$taxonID`.}
#'   \item{locality}{Character. Geographic scope of the assessment (e.g., "Global").}
#'   \item{source}{Character. Citation or source reference for the IUCN Red List assessment.}
#'   \item{threatStatus}{Character. IUCN Red List conservation category (e.g., "Critically Endangered", "Endangered", "Vulnerable", "Near Threatened", "Least Concern", "Data Deficient", "Extinct").}
#'   \item{occurrenceStatus}{Character. Status of occurrence (e.g., "Present", "Absent").}
#' }
#'
#' @source
#' International Union for Conservation of Nature (IUCN) hosted on GBIF.
#'
#' Dataset Information:
#' - Title: The IUCN Red List of Threatened Species (Distribution Extension)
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
#' data(iucn_threatstatus)
#' head(iucn_threatstatus)
#'
#' @docType data
#' @usage data(iucn_threatstatus)
#' @keywords datasets
"iucn_threatstatus"
