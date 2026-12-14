test_that("the genus index follows the packaged taxonomy", {
  genera <- unique(iucn_taxon$genus)
  expect_setequal(iucn_genus$genus_name, genera[!is.na(genera) & nzchar(genera)])
  expect_equal(anyDuplicated(iucn_genus$genus_name), 0L)
  expect_equal(iucn_snapshot()$License, "CC-BY-4.0")
})

test_that("unexpected metadata blocks processing", {
  path <- tempfile()
  dir.create(path)
  xml <- paste0("<root><dataset><title>The IUCN Red List of Threatened Species</title>",
                "<licensed><identifier>CC-BY-4.0</identifier>",
                "<url>https://spdx.org/licenses/CC-BY-4.0.html</url></licensed>",
                "<pubDate>2026-07-28</pubDate></dataset>",
                "<citation>Version 2026-1 https://doi.org/10.15468/0qnb58</citation></root>")
  file <- file.path(path, "eml.xml")
  writeLines(xml, file)
  expect_equal(validate_eml(path)$Version, "2026-1")
  writeLines(sub("CC-BY", "CC-BY-NC", xml), file)
  expect_error(validate_eml(path), "license")
  writeLines(sub("0qnb58", "other", xml), file)
  expect_error(validate_eml(path), "DOI")
})
