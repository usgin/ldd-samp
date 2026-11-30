"""Validate samp v1.1 draft instances against testSchema20261021.xsd.

The draft schema imports https://pds.nasa.gov/pds4/pds/v1/PDS4_PDS_1M00.xsd;
lxml cannot fetch https, so that URL is redirected to a local copy.

usage: validate_draft.py <schema.xsd> <local pds dir> <instance.xml>...

Setup (once): download the official schema into a local folder, e.g.
    mkdir pds
    curl -o pds/PDS4_PDS_1M00.xsd https://pds.nasa.gov/pds4/pds/v1/PDS4_PDS_1M00.xsd

Example (from development/SMRwork/; requires lxml):
    python validate_draft.py "Sample LDD/drafts/testSchema20261021.xsd" pds \
        "Sample LDD/drafts/exampleInstanceSampleDescription.xml" \
        annotatedInstanceSampleDescription.xml

XSD validation only; the draft Schematron rules (testSchema20261021.sch)
use XPath 2.0 and are not checked.
"""
import sys
from pathlib import Path
from lxml import etree

PDS_URL = "https://pds.nasa.gov/pds4/pds/v1/"


class PdsResolver(etree.Resolver):
    def __init__(self, local_dir):
        super().__init__()
        self.local_dir = Path(local_dir)

    def resolve(self, url, pubid, context):
        if url.startswith(PDS_URL):
            local = self.local_dir / url[len(PDS_URL):]
            return self.resolve_filename(str(local), context)
        return None


schema_path, pds_dir, *instances = sys.argv[1:]
parser = etree.XMLParser()
parser.resolvers.add(PdsResolver(pds_dir))
schema = etree.XMLSchema(etree.parse(schema_path, parser))
print(f"schema compiles: {Path(schema_path).name}")

for inst in instances:
    doc = etree.parse(inst)
    ok = schema.validate(doc)
    print(f"\n{inst}: {'VALID' if ok else 'INVALID'}")
    for e in list(schema.error_log)[:25]:
        print(f"  line {e.line}: {e.message}")
    if len(schema.error_log) > 25:
        print(f"  ... {len(schema.error_log) - 25} more")
