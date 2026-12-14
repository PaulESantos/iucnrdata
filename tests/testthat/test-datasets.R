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

test_that("iucn_threatstatus dataset structure is correct", {
  expect_s3_class(iucn_threatstatus, "tbl_df")

  expected_columns <- c(
    "taxonID", "locality", "source", "threatStatus", "occurrenceStatus"
  )
  expect_named(iucn_threatstatus, expected_columns)
  expect_gt(nrow(iucn_threatstatus), 0)
})

test_that("iucn_check_version works", {
  local_mocked_bindings(get_iucn_version = function() NA_character_)
  expect_true(is.na(iucn_check_version(silent = TRUE)))
})
