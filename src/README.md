# LDD Source Directory

This directory should contain one IngestLDD for the LDD being built.
The file name *must* end with the string "IngestLDD" in order for the
auto-generation script to recognize the file.

**The auto-generation script does not currently support retaining or
building multiple versions of an LDD.**

## Files

* **[PDS4_EXAMPLE_IngestLDD.xml](PDS4_EXAMPLE_IngestLDD.xml)**: template
  placeholder from the PDS `ldd-template` repo (namespace `example`, one
  attribute and one class). It has not yet been replaced by the SAMP IngestLDD.
  The current SAMP IngestLDD (2026-10-08) is
  [development/SMRwork/Sample LDD/LDD/Ingest_LDD_SAMPLE_1M00_1000.xml](../development/SMRwork/Sample%20LDD/LDD/Ingest_LDD_SAMPLE_1M00_1000.xml).
  It validates against both IM versions in `pds4_versions.txt` (1.22.0.0 and
  1.27.0.0) as is. To build it, put it here in place of the example, with a
  file name ending in `IngestLDD`.
* **[dependencies/](dependencies)**: git submodules for LDDs this dictionary
  depends on (currently none).
