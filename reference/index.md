# Package index

## Core Open Datasets (GBIF Darwin Core Archive)

Datasets providing taxonomy, threat status, and vernacular names.

- [`iucn_genus`](https://paulesantos.github.io/iucnrdata/reference/iucn_genus.md)
  : Genus index derived from the bundled GBIF taxonomy
- [`iucn_taxon`](https://paulesantos.github.io/iucnrdata/reference/iucn_taxon.md)
  : IUCN Red List Taxonomy Dataset from GBIF (Darwin Core Archive)
- [`iucn_threatstatus`](https://paulesantos.github.io/iucnrdata/reference/iucn_threatstatus.md)
  : IUCN Red List Threat Status Dataset from GBIF (Darwin Core Archive)
- [`iucn_vernacularname`](https://paulesantos.github.io/iucnrdata/reference/iucn_vernacularname.md)
  : Vernacular (Common) Names Data from GBIF (Darwin Core Archive)

## Dynamic GBIF Download & Tidying

Functions to fetch and parse the latest GBIF archive.

- [`download_iucn_gbif()`](https://paulesantos.github.io/iucnrdata/reference/download_iucn_gbif.md)
  : Download IUCN Red List Darwin Core Archive from GBIF
- [`process_iucn_gbif()`](https://paulesantos.github.io/iucnrdata/reference/process_iucn_gbif.md)
  : Process IUCN Darwin Core Archive Data from GBIF into 3 Core Datasets

## Version Utilities

Functions to inspect and verify dataset versions.

- [`iucn_snapshot()`](https://paulesantos.github.io/iucnrdata/reference/iucn_snapshot.md)
  : Read the installed GBIF snapshot metadata offline
- [`iucnrdata_version()`](https://paulesantos.github.io/iucnrdata/reference/iucnrdata_version.md)
  : View the Version of iucnrdata Available
- [`get_iucn_version()`](https://paulesantos.github.io/iucnrdata/reference/get_iucn_version.md)
  : Look up the Red List version in the GBIF citation
- [`iucn_check_version()`](https://paulesantos.github.io/iucnrdata/reference/iucn_check_version.md)
  : Compare the installed snapshot with GBIF online
