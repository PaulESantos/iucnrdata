#' IUCN Red List Distribution and Threat Status Dataset from GBIF (Darwin Core Archive)
#'
#' Geographic distribution, IUCN Red List category (`threatStatus`), locality,
#' establishment means, occurrence status, and citation metadata for taxa in
#' the IUCN Red List of Threatened Species, derived from the GBIF Darwin Core
#' Archive distribution extension (`distribution.txt`). Column names preserve
#' the Darwin Core terms defined in `meta.xml`.
#'
#' @format A tibble with 178,011 rows and 7 columns:
#' \describe{
#'   \item{taxonID}{Character. Foreign key linking the distribution record to `iucn_taxon$taxonID`.}
#'   \item{countryCode}{Character. Two-letter ISO country code if applicable.}
#'   \item{locality}{Character. Geographic scope of the assessment (e.g., "Global").}
#'   \item{source}{Character. Citation or source reference for the distribution assessment.}
#'   \item{establishmentMeans}{Character. Origin or establishment means in the locality.}
#'   \item{threatStatus}{Character. IUCN Red List conservation category (e.g., "Critically Endangered", "Endangered", "Vulnerable", "Near Threatened", "Least Concern", "Data Deficient", "Extinct").}
#'   \item{occurrenceStatus}{Character. Status of occurrence (e.g., "Present").}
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
#' data(iucn_distribution)
#' head(iucn_distribution)
#'
#' @docType data
#' @usage data(iucn_distribution)
#' @keywords datasets
"iucn_distribution"
