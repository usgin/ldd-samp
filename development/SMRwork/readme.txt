This folder contains some text xml instances and templates, compilations of properties for sample description and other work files for developing a pds Samples LDD

*** NOTE: PDS4_SAMP_IngestLDD.xml (aligned to PDS4 IM 1.21.0.0) is NOT the latest
*** version of the SAMP IngestLDD. It is the May 2026 version (last modified
*** 2026-05-06). The latest is Sample LDD/LDD/Ingest_LDD_SAMPLE_1M00_1000.xml
*** (2026-10-08, IM 1.22.0.0), which has not yet been aligned to 1.21.0.0.

FILES IN THIS FOLDER
====================

LDD source and working schemas
------------------------------
PDS4_SAMP_IngestLDD.xml
    The SAMP IngestLDD (v1.0.0.0, last modified 2026-05-06, by T. Cornet, ESA/PSA),
    retargeted to PDS4 IM 1.21.0.0: only the two header references were changed
    from PDS4_PDS_1M00 to PDS4_PDS_1L00, to match pds4_versions.txt. Validates
    against PDS4_PDS_1L00.xsd. Named to end in "IngestLDD" so it can be moved into
    src/ for the CI build.
    NOT THE LATEST VERSION: it is based on the May 2026 IngestLDD. The newer
    2026-10-08 IngestLDD (Sample LDD/LDD/Ingest_LDD_SAMPLE_1M00_1000.xml) adds
    sample identifier and synthesis classes and the mineral_name enumeration,
    and still needs the same 1.21.0.0 alignment.

validate_draft.py
    Python (lxml) script that XSD-validates draft samp v1.1 instances against
    Sample LDD/drafts/testSchema20261021.xsd. The schema imports the official
    PDS4_PDS_1M00.xsd over https, which lxml cannot fetch, so the script
    redirects that URL to a local copy. Setup and usage are in the docstring.
    Schematron rules are not checked.

Instance documents and templates
--------------------------------
annotatedInstance1.xml
    A samp:Sample instance (samp/v1.1 namespace) for PDS4_SAMP_1M00_1000-REV.xsd,
    annotated with comments that list enumerated values and give review notes.
    Annotated version of Sample LDD/LDD/instance1.xml.

annotatedInstanceSampleDescription.xml
    Proposed restructuring of samp:Sample (samp/v1.1): adds name and description,
    a richer Identifier (code, identifier_scheme, identifier_url, description),
    Alternate_Identifiers, Classification, reorganized SampleDescription
    vocabularies, a Curation section, a Sampling_Event in Natural_Sample_Context,
    and Related_Resources. Placeholder values and comments explain each element. This is the instance referred to in SMR-LDDreviewNotes.txt.

draft_sample_context_product.xml
    Skeleton PDS4 Product_Context label for a sample context product (IM 1.26.0.0 /
    1Q00): Identification_Area with an IGSN-based LID, aliases, and modification
    history; the Discipline_Area and Target are empty placeholders.

test_product_sample_PASS.xml
    ESA/PSA test label (Product_Ancillary, IM 1.22.0.0) showing samp v1 content in
    the Discipline_Area; expected to pass validation against PDS4_SAMP_1M00_1000.

Property compilations and crosswalks
------------------------------------
SAM-1M00Properties.xlsx
    Every leaf property in PDS4_SAMP_1M00_1000.xsd: XML path, property name, PDS4
    data type (with unit attribute where required), cardinality, and description.

SampleDescriptionProperties.xlsx
    Working list of candidate values for sample description properties (grain
    size, grain shape, crystallinity, texture terms, etc.), with comments on
    definitions and on inconsistencies in the SAMP vocabularies.

(The iSamples crosswalk spreadsheet is one level up, in development/.)

Review notes and assessments
----------------------------
SMR-LDDreviewNotes.txt
    S. Richard's review of PDS4_SAMP_1M00_1000-REV.xsd. Recommends a name and free-
    text description; an expanded identifier (code, scheme, url, description);
    SESAR-style classification (material_provenance, general_material_type, 0..*
    material_classification); simplifying the structured Sample_Description; a
    Curation section; a sampling_event in Natural_Sample_Context; and
    Related_Resource links (RFC 8288 style) to parent/child samples, datasets, and
    analogues. A longer version is development/SMR-LDDreviewNotes.docx.

SAMP_LDD_Assessment_GeoADS_v2.docx
    "Assessment of the PDS4 Sample (SAMP) Local Data Dictionary": PDS Geosciences
    Node and Astromaterials Data System pre-meeting analysis of SAMP v1.0.0.0
    (2026-05-14), prepared in response to Thomas Cornet (ESA/PSA). Judges it fit
    for the Mars Missions Analogue Sample Library use case, and lists the work
    needed before Geo/ADS can endorse it as a community Discipline dictionary.

Speclib_SAMP_Missing_Items.docx
    "SAMP v1.0.0.0 - Missing Items and Gaps" for the June 2026 SpecLib/SAMP
    coordination meeting: a prioritized table of what SAMP needs before it can
    replace SpecLib's Specimen_Parameters and Specimen_Classification classes
    (free-text description, parent-sample linkage, custody chain, numeric
    particle size, etc.).

ARES Collections metadata 2026.docx
    Notes on NASA JSC ARES sample collections (lunar samples catalog and API):
    example sample record (Apollo 15 sample 15555) and the catalog's mission and
    sample-classification search terms. Background for mapping curation metadata.

June 8, 2026 Geo/ADS working meeting (LDEO)
-------------------------------------------
01-GeoADS_Welcome_Goals.pptx
    Session 1 slides: logistics, introduction of PDS Geosciences Node and the
    Astromaterials Data System, and meeting goals.

02-GeoADS_SAMP_Walkthrough.pptx
    Session 2 slides: PDS4 basics (labels, Information Model, LDDs) and a walk-
    through of what SAMP v1.0 does and does not do.

SpecLib_SAMP_Coordination.pptx
    10:45 session slides: background on the PDS Spectral Library (SpecLib) and the
    question of whether SAMP should replace or coexist with SpecLib's specimen
    classes, and what SAMP needs first.

06-GeoADS_Phase1_WorkingDoc.docx
    Session 6 working document: Phase 1 scope (what must be fixed before SAMP is
    deployed beyond MM-ASL/PSA, endorsed by Geo/ADS, and submitted for namespace
    registration), with an issue list to assign owners and dates.

07-GeoADS_Phase2_WorkingDoc.docx
    Session 7 working document: Phase 2 scope and community path (JSC Curation,
    meteoritical and Earth-science sample groups, mission teams), outreach owners,
    and possible funding routes.


Sample LDD/LDD/  (schemas and source from ESA/PSA, October 2026 build)
------------------------------------------------------------------------
Ingest_LDD_SAMPLE_1M00_1000.xml
    Newer SAMP IngestLDD (v1.0.0.0, last modified 2026-10-08, by T. Cornet,
    A. Knight, R. Deng), IM 1.22.0.0. Compared with the May version it adds
    sample identifier classes (Sample_Identifier, Sample_Identifiers) and synthesis
    classes (Synthesis_Facility, Synthesis_Protocol), and a mineral_name
    enumeration with about 6,000 values (hence the 33,000-line file).

PDS4_SAMP_1M00_1000.xsd
    XML schema generated by LDDTool from the October IngestLDD (IM 1.22.0.0,
    namespace http://pds.nasa.gov/pds4/samp/v1).

PDS4_SAMP_1M00_1000-REV.xsd
    The same schema with the target namespace changed to samp/v1.1; this is the
    version reviewed in SMR-LDDreviewNotes and used by the v1.1 instance files.

PDS4_SAMP_1M00_1000.sch
    Schematron rules generated with the schema: enumerated-value checks and the
    dictionary's custom rules.

PDS4_SAMP_1M00_1000.xml
    PDS4 Product_XML_Schema label describing the generated schema files.

PDS4_SAMP_1M00_1000_Sample.png
    Diagram of the samp:Sample class hierarchy showing every class and attribute.
    Reflects the May 2026 structure (no identifier or synthesis classes).

Related_Resource_fragment.xsd
    Draft schema fragment adding a samp:Related_Resource class of Resource_Link
    elements, modeled on IETF RFC 8288 web linking and ISO 19115-1
    MD_AssociatedResource, for links to documents, data, images, other samples,
    and context products.

instance1.xml
    Unannotated samp:Sample example instance (samp/v1.1) for
    PDS4_SAMP_1M00_1000-REV.xsd. See ../../annotatedInstance1.xml.

ipda-sample-archiving-cornet.pdf
    T. Cornet (ESA ESAC), "Sample Return Mission Archival - Mars Missions Analogue
    Sample Library", 2026-05-19; 40-slide IPDA presentation on the MM-ASL and
    archiving samples in PDS4.

Sample LDD/drafts/  (S. Richard draft revisions, October 2026)
--------------------------------------------------------------
testSchema20261021.xsd
    Schema to validate the draft samp v1.1 instances against. It imports the
    official PDS4 IM 1.22 schema (PDS4_PDS_1M00.xsd) for all pds: types.
    exampleInstanceSampleDescription.xml validates against it.
    Draft samp v1.1 schema implementing the restructured samp:Sample: name,
    description, Identifier, Alternate_Identifiers, material_provenance,
    object_type, general_material_type, material_classification,
    SampleDescription, Natural_Sample_Context, Synthetic_Sample_Context, Curation.

testSchema20261021.sch
    Draft Schematron for testSchema20261021.xsd: a Resource_Link with relation_type
    'Analogue_Sample_Of' must carry an inline samp:Analogue_Object.

exampleInstanceSampleDescription.xml
    Example instance of the draft schema, an earlier form of
    ../../annotatedInstanceSampleDescription.xml without the comments.
