# Run from the package root. Only a GBIF ZIP can feed the distributed objects.
source("R/provenance.R")
source("R/get_gbif_data.R")
archive <- "darwin-core-gbif/iucn-latest.zip"
directory <- extract_gbif(archive, tempfile())
metadata <- validate_eml(directory)
metadata$SHA256 <- digest::digest(file = archive, algo = "sha256")
metadata$Downloaded <- Sys.getenv("GBIF_DOWNLOAD_DATE", "unknown")
receipt <- paste0(archive, ".dcf")
if (file.exists(receipt)) {
  download <- read.dcf(receipt)
  stopifnot(download[1, "SHA256"] == metadata$SHA256)
  metadata$Downloaded <- download[1, "Downloaded"]
}
history <- file.path("inst", "provenance", paste0(metadata$Version, ".dcf"))
if (file.exists(history)) {
  previous <- read.dcf(history)
  stopifnot(previous[1, "SHA256"] == metadata$SHA256)
  if (previous[1, "Downloaded"] != "unknown")
    metadata$Downloaded <- previous[1, "Downloaded"]
}
tables <- process_iucn_gbif(directory)
tx <- tables$iucn_taxon
ids <- split(tx$taxonID, tx$genus)
ids <- ids[nzchar(names(ids))]
tables$iucn_genus <- tibble::tibble(
  genus_name = names(ids),
  internal_ids = unname(vapply(ids, function(x) paste(unique(x), collapse = " - "), ""))
)
stopifnot(all(vapply(tables, nrow, integer(1)) > 0))
for (key in names(tables)) {
  path <- file.path("data", paste0(key, ".rda"))
  old <- new.env(parent = emptyenv())
  if (file.exists(path) && identical(load(path, old), key) &&
      identical(old[[key]], tables[[key]])) next
  save(list = key, envir = list2env(tables), file = path, compress = "xz")
}
for (key in names(tables)) {
  check <- new.env(parent = emptyenv())
  stopifnot(identical(load(file.path("data", paste0(key, ".rda")), check), key),
            identical(check[[key]], tables[[key]]))
}
dir.create(dirname(history), recursive = TRUE, showWarnings = FALSE)
write.dcf(as.data.frame(metadata), history)
file.copy(history, "inst/snapshot.dcf", overwrite = TRUE)
