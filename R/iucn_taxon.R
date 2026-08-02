#' IUCN Red List Taxonomy Dataset from GBIF (Darwin Core Archive)
#'
#' Complete taxonomic classification, authorship, rank, taxonomic status
#' (`accepted` or `synonym`), and bibliographic citation for taxa in the IUCN
#' Red List of Threatened Species, derived from the GBIF Darwin Core Archive
#' core file (`taxon.txt`). Column names preserve the Darwin Core terms defined
#' in `meta.xml`.
#'
#' @format A tibble with 310,544 rows and 16 columns:
#' \describe{
#'   \item{taxonID}{Character. Unique taxon identifier.}
#'   \item{scientificName}{Character. Full scientific name of the taxon with authorship.}
#'   \item{kingdom}{Character. Kingdom classification.}
#'   \item{phylum}{Character. Phylum classification.}
#'   \item{class}{Character. Class classification.}
#'   \item{order}{Character. Order classification.}
#'   \item{family}{Character. Family classification.}
#'   \item{genus}{Character. Genus name.}
#'   \item{specificEpithet}{Character. Specific epithet of the species.}
#'   \item{scientificNameAuthorship}{Character. Taxonomic authority who described the taxon.}
#'   \item{taxonRank}{Character. Rank of the taxon (e.g., "species", "subspecies").}
#'   \item{infraspecificEpithet}{Character. Infraspecific epithet if applicable.}
#'   \item{taxonomicStatus}{Character. Status of the taxon name ("accepted" or "synonym").}
#'   \item{acceptedNameUsageID}{Character. ID of the accepted name if the row represents a synonym.}
#'   \item{bibliographicCitation}{Character. Complete bibliographic citation for the individual species assessment.}
#'   \item{references}{Character. URL link to the official IUCN Red List species page.}
#' }
#'
#' @source
#' International Union for Conservation of Nature (IUCN) hosted on GBIF.
#'
#' Dataset Information:
#' - Title: The IUCN Red List of Threatened Species (Taxon Core)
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
#' data(iucn_taxon)
#' head(iucn_taxon)
#'
#' @docType data
#' @usage data(iucn_taxon)
#' @keywords datasets
"iucn_taxon"
