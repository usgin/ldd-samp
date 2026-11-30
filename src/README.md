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
  A SAMP IngestLDD aligned to IM 1.21.0.0 is in
  [development/SMRwork/PDS4_SAMP_IngestLDD.xml](../development/SMRwork/PDS4_SAMP_IngestLDD.xml),
  but it is **not the latest version**. It is the May 2026 IngestLDD. The newer
  2026-10-08 version,
  [Ingest_LDD_SAMPLE_1M00_1000.xml](../development/SMRwork/Sample%20LDD/LDD/Ingest_LDD_SAMPLE_1M00_1000.xml),
  is still on IM 1.22.0.0.
* **[dependencies/](dependencies)**: git submodules for LDDs this dictionary
  depends on (currently none).
