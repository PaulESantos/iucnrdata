test_that("iucn_vernacularname dataset structure is correct", {
  expect_s3_class(iucn_vernacularname, "tbl_df")

  expected_columns <- c("taxonID", "language", "vernacularName", "isPreferredName")
  expect_named(iucn_vernacularname, expected_columns)

  expect_type(iucn_vernacularname$taxonID, "character")
  expect_type(iucn_vernacularname$language, "character")
  expect_type(iucn_vernacularname$vernacularName, "character")
  expect_type(iucn_vernacularname$isPreferredName, "logical")

  expect_false(any(is.na(iucn_vernacularname$taxonID)))
  expect_false(any(is.na(iucn_vernacularname$vernacularName)))
  expect_true(all(iucn_vernacularname$isPreferredName %in% c(TRUE, FALSE, NA)))
})
