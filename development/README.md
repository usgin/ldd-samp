# Development Work Files

Background material, review notes, and draft schemas for developing the PDS4
Sample (`samp:`) LDD. Nothing in this folder is used by the CI build; the
dictionary that CI builds lives in `src/`.

## Files

* **[SMR-LDDreviewNotes.docx](SMR-LDDreviewNotes.docx)**: "Notes on PDS LDD for
  material samples" by Stephen Richard. Full, illustrated version of
  `SMRwork/SMR-LDDreviewNotes.txt`: reviews `PDS4_SAMP_1M00_1000-REV.xsd` and
  recommends a name and free-text description, an expanded identifier model,
  SESAR-style classification, a simpler sample description, curation and
  sampling-event information, and Related_Resource links.
* **[iSamples metadata mapping to other scheme.xlsx](iSamples%20metadata%20mapping%20to%20other%20scheme.xlsx)**:
  crosswalk from iSamples Core 2.0 to other sample metadata schemes. Sheets:
  Crosswalk, MIDS, IGSN, DataCite4.3, OpenDS, DataCiteArcheology, PDS4Sample
  (SAMP 1.0.0.0), JSCAres, SESAR.
* **[SMRwork/](SMRwork)**: working files, including the current SAMP IngestLDD
  (`SMRwork/Sample LDD/LDD/Ingest_LDD_SAMPLE_1M00_1000.xml`, 2026-10-08, which
  validates against both target IM versions, 1.22.0.0 and 1.27.0.0), ESA/PSA schema builds, draft samp v1.1 schemas and instances,
  property compilations, and June 2026 Geo/ADS meeting materials. See
  [SMRwork/readme.txt](SMRwork/readme.txt) for a file-by-file list.
