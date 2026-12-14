utils::globalVariables(c(
  ".", ":=", "..existing_cols", "taxonID", "scientificName", "kingdom",
  "phylum", "class", "order", "family", "genus", "specificEpithet",
  "scientificNameAuthorship", "taxonRank", "infraspecificEpithet",
  "taxonomicStatus", "acceptedNameUsageID", "bibliographicCitation",
  "references", "language", "vernacularName", "isPreferredName",
  "locality", "source", "threatStatus", "occurrenceStatus"
))

#' Download IUCN Red List Darwin Core Archive from GBIF
#'
#' Downloads the latest IUCN Red List dataset hosted on GBIF as a Darwin Core Archive (DwC-A) ZIP file.
#'
#' @param dest_dir Character. Directory where the ZIP file and extracted contents will be saved. Defaults to a temporary directory `tempdir()`.
#' @param overwrite Logical. Whether to overwrite existing downloaded zip files. Default is `FALSE`.
#' @param url Character. The download URL for the GBIF IUCN dataset ZIP. Defaults to `"https://hosted-datasets.gbif.org/datasets/iucn/iucn-latest.zip"`.
#'
#' @return A character string representing the file path of the directory containing the unzipped Darwin Core files.
#'
#' @details
#' Dataset Citation:
#' IUCN (2026). The IUCN Red List of Threatened Species. Version 2026-1.
#' Hosted by GBIF Secretariat. DOI: 10.15468/0qnb58.
#' URL: https://www.gbif.org/dataset/19491596-35ae-4a91-9a98-85cf505f1bd3
#'
#' @importFrom utils download.file unzip
#' @importFrom cli cli_inform cli_progress_step
#' @export
#'
#' @examples
#' \dontrun{
#' dwc_path <- download_iucn_gbif()
#' datasets <- process_iucn_gbif(dwc_path)
#' head(datasets$iucn_taxon)
#' }
download_iucn_gbif <- function(dest_dir = tempdir(), overwrite = FALSE, url = "https://hosted-datasets.gbif.org/datasets/iucn/iucn-latest.zip") {
  if (!dir.exists(dest_dir)) {
    dir.create(dest_dir, recursive = TRUE)
  }

  zip_path <- file.path(dest_dir, "iucn-latest.zip")

  if (!file.exists(zip_path) || overwrite) {
    cli::cli_inform(c(
      "i" = "Downloading IUCN dataset from GBIF",
      "*" = "Source: {.url {url}}"
    ))
    utils::download.file(url = url, destfile = zip_path, mode = "wb", quiet = FALSE)
    write.dcf(data.frame(Downloaded = as.character(Sys.Date()),
                         SHA256 = digest::digest(file = zip_path, algo = "sha256")),
              paste0(zip_path, ".dcf"))
  } else {
    cli::cli_inform("i" = "Using existing downloaded ZIP file: {.path {zip_path}}")
  }

  cli::cli_progress_step("Extracting Darwin Core Archive to {.path {dest_dir}}")
  extract_gbif(zip_path, tempfile("dwca-", tmpdir = dest_dir))
}

#' Process IUCN Darwin Core Archive Data from GBIF into 3 Core Datasets
#'
#' Reads Darwin Core text files (`taxon.txt`, `distribution.txt`,
#' `vernacularname.txt`) extracted from the GBIF IUCN archive into three data
#' frames using the column names defined by the archive `meta.xml`. Note that
#' `distribution.txt` is parsed into `iucn_threatstatus`, retaining key fields
#' (`threatStatus`, `source`, `locality`, `occurrenceStatus`) while dropping empty
#' country-level distribution columns.
#'
#' @param dwc_dir Character. Path to the directory containing the unzipped GBIF Darwin Core text files (`taxon.txt`, `distribution.txt`, `vernacularname.txt`).
#'
#' @return A named list containing three tibbles:
#' \describe{
#'   \item{iucn_taxon}{A tibble with taxonomic classification, authorship, taxonomic status, and references.}
#'   \item{iucn_threatstatus}{A tibble with IUCN Red List category (`threatStatus`), assessment citations, locality, and occurrence status.}
#'   \item{iucn_vernacularname}{A tibble with vernacular names linked to `taxonID`, languages, and preferred name status.}
#' }
#'
#' @importFrom data.table fread setnames
#' @importFrom tibble as_tibble
#' @importFrom cli cli_abort cli_progress_step
#' @export
#'
#' @examples
#' \dontrun{
#' dwc_dir <- download_iucn_gbif()
#' gbif_data <- process_iucn_gbif(dwc_dir)
#' taxon <- gbif_data$iucn_taxon
#' threat_status <- gbif_data$iucn_threatstatus
#' vernacular <- gbif_data$iucn_vernacularname
#' }
process_iucn_gbif <- function(dwc_dir) {
  taxon_file <- file.path(dwc_dir, "taxon.txt")
  dist_file <- file.path(dwc_dir, "distribution.txt")
  vn_file <- file.path(dwc_dir, "vernacularname.txt")

  if (!file.exists(taxon_file)) {
    cli::cli_abort(c(
      "Could not find {.file taxon.txt} in directory",
      "x" = "Path specified: {.path {dwc_dir}}",
      "i" = "Ensure you have unzipped the GBIF archive correctly."
    ))
  }

  validate_eml(dwc_dir)
  schema <- xml2::read_xml(file.path(dwc_dir, "meta.xml"), options = "NONET")
  xml2::xml_ns_strip(schema)
  read_dwc_table <- function(file, col_names) {
    path <- sprintf("//location[text()='%s']/../..", basename(file))
    fields <- xml2::xml_find_all(schema, paste0(path, "/field"))
    terms <- basename(xml2::xml_attr(fields, "term"))
    if (!identical(terms, col_names[-1]) ||
        !identical(as.integer(xml2::xml_attr(fields, "index")), seq_along(terms))) {
      stop("Unexpected Darwin Core schema in ", basename(file))
    }
    df <- data.table::fread(
      file = file,
      sep = "\t",
      header = FALSE,
      quote = "",
      encoding = "UTF-8",
      na.strings = "",
      fill = TRUE,
      colClasses = "character",
      data.table = FALSE
    )

    data.table::setnames(df, col_names)
    df
  }

  clean_cols <- function(df) {
    df <- as.data.frame(df, stringsAsFactors = FALSE)
    for (col in names(df)) {
      if (is.character(df[[col]])) {
        df[[col]] <- gsub("[\r\n]", " ", df[[col]])
        df[[col]] <- gsub("[\\x00]", "", df[[col]], perl = TRUE)
      }
    }
    tibble::as_tibble(df)
  }

  cli::cli_progress_step("Reading {.file taxon.txt}")
  tx <- read_dwc_table(
    taxon_file,
    c(
      "taxonID", "scientificName", "kingdom", "phylum", "class", "order",
      "family", "genus", "specificEpithet", "scientificNameAuthorship",
      "taxonRank", "infraspecificEpithet", "taxonomicStatus",
      "acceptedNameUsageID", "bibliographicCitation", "references"
    )
  )
  tx <- clean_cols(tx)

  iucn_threatstatus <- NULL
  if (file.exists(dist_file)) {
    cli::cli_progress_step("Reading {.file distribution.txt}")
    dist <- read_dwc_table(
      dist_file,
      c(
        "taxonID", "countryCode", "locality", "source",
        "establishmentMeans", "threatStatus", "occurrenceStatus"
      )
    )
    # Select active non-empty columns
    dist_clean <- dist[, c("taxonID", "locality", "source", "threatStatus", "occurrenceStatus")]
    iucn_threatstatus <- clean_cols(dist_clean)
  }

  iucn_vernacularname <- NULL
  if (file.exists(vn_file)) {
    cli::cli_progress_step("Reading {.file vernacularname.txt}")
    vn <- read_dwc_table(
      vn_file,
      c("taxonID", "language", "vernacularName", "isPreferredName")
    )
    vn$isPreferredName <- as.logical(vn$isPreferredName)
    iucn_vernacularname <- clean_cols(vn)
  }

  return(list(
    iucn_taxon = tx,
    iucn_threatstatus = iucn_threatstatus,
    iucn_vernacularname = iucn_vernacularname
  ))
}
