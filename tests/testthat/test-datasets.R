test_that("iucn_taxon dataset structure is correct", {
  expect_s3_class(iucn_taxon, "tbl_df")

  expected_columns <- c(
    "taxonID", "scientificName", "kingdom", "phylum", "class", "order",
    "family", "genus", "specificEpithet", "scientificNameAuthorship",
    "taxonRank", "infraspecificEpithet", "taxonomicStatus",
    "acceptedNameUsageID", "bibliographicCitation", "references"
  )
  expect_named(iucn_taxon, expected_columns)
  expect_gt(nrow(iucn_taxon), 0)
})

test_that("iucn_distribution dataset structure is correct", {
  expect_s3_class(iucn_distribution, "tbl_df")

  expected_columns <- c(
    "taxonID", "countryCode", "locality", "source", "establishmentMeans",
    "threatStatus", "occurrenceStatus"
  )
  expect_named(iucn_distribution, expected_columns)
  expect_gt(nrow(iucn_distribution), 0)
})

test_that("iucn_check_version works", {
  expect_silent(iucn_check_version(silent = TRUE))
})
