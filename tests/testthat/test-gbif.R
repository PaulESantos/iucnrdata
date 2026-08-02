test_that("process_iucn_gbif works on local DwC-A directory", {
  search_dirs <- c("darwin-core-gbif", "../darwin-core-gbif", "../../darwin-core-gbif")
  found <- search_dirs[dir.exists(search_dirs)]
  skip_if(length(found) == 0, "darwin-core-gbif directory not available")

  dwc_dir <- found[1]
  res <- process_iucn_gbif(dwc_dir)

  expect_type(res, "list")
  expect_named(res, c("iucn_taxon", "iucn_threatstatus", "iucn_vernacularname"))

  expect_s3_class(res$iucn_taxon, "tbl_df")
  expect_gt(nrow(res$iucn_taxon), 0)

  expect_s3_class(res$iucn_threatstatus, "tbl_df")
  expect_gt(nrow(res$iucn_threatstatus), 0)
  expect_true("threatStatus" %in% names(res$iucn_threatstatus))

  expect_s3_class(res$iucn_vernacularname, "tbl_df")
  expect_gt(nrow(res$iucn_vernacularname), 0)
  expect_true("language" %in% names(res$iucn_vernacularname))
})

test_that("iucn_taxon dataset structure is correct", {
  expect_s3_class(iucn_taxon, "tbl_df")
  expect_gt(nrow(iucn_taxon), 0)

  expected_cols <- c(
    "taxonID", "scientificName", "kingdom", "phylum", "class", "order",
    "family", "genus", "specificEpithet", "scientificNameAuthorship",
    "taxonRank", "infraspecificEpithet", "taxonomicStatus",
    "acceptedNameUsageID", "bibliographicCitation", "references"
  )
  expect_named(iucn_taxon, expected_cols)
})

test_that("iucn_threatstatus dataset structure is correct", {
  expect_s3_class(iucn_threatstatus, "tbl_df")
  expect_gt(nrow(iucn_threatstatus), 0)

  expected_cols <- c(
    "taxonID", "locality", "source", "threatStatus", "occurrenceStatus"
  )
  expect_named(iucn_threatstatus, expected_cols)
})

test_that("iucn_vernacularname dataset structure is correct", {
  expect_s3_class(iucn_vernacularname, "tbl_df")
  expect_gt(nrow(iucn_vernacularname), 0)

  expected_cols <- c("taxonID", "language", "vernacularName", "isPreferredName")
  expect_named(iucn_vernacularname, expected_cols)
})
