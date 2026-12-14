extract_version <- function(citation) {
  matches <- regmatches(citation, gregexpr("Version [0-9]{4}-[0-9]+", citation))
  versions <- unique(unlist(matches))
  if (length(versions) == 1L) versions else NA_character_
}

validate_eml <- function(directory) {
  doc <- xml2::read_xml(file.path(directory, "eml.xml"), options = "NONET")
  field <- function(path) {
    nodes <- xml2::xml_find_all(doc, path)
    if (length(nodes) != 1L) stop("Missing or ambiguous metadata field ", path)
    trimws(xml2::xml_text(nodes))
  }
  citation <- field("//citation")
  version <- extract_version(citation)
  if (!identical(field("//dataset/title"), "The IUCN Red List of Threatened Species") ||
      !grepl("https://doi\\.org/10\\.15468/0qnb58([[:space:]]|$)", citation) ||
      is.na(version)) stop("Unexpected dataset DOI, title or version.")
  if (field("//dataset/licensed/identifier") != "CC-BY-4.0" ||
      !field("//dataset/licensed/url") %in% c("https://spdx.org/licenses/CC-BY-4.0.html",
                                             "https://creativecommons.org/licenses/by/4.0/")) {
    stop("Expected CC-BY-4.0 in eml.xml. Review the license before processing.")
  }
  list(Version = sub("Version ", "", version), DOI = "10.15468/0qnb58",
       License = "CC-BY-4.0", Published = field("//dataset/pubDate"))
}

extract_gbif <- function(zip_path, directory) {
  files <- c("eml.xml", "meta.xml", "taxon.txt", "distribution.txt", "vernacularname.txt")
  entries <- utils::unzip(zip_path, list = TRUE)$Name
  if (!all(files %in% entries) || anyDuplicated(entries)) stop("Invalid GBIF archive.")
  utils::unzip(zip_path, files = "eml.xml", exdir = directory)
  validate_eml(directory)
  utils::unzip(zip_path, files = files[-1], exdir = directory)
  directory
}
