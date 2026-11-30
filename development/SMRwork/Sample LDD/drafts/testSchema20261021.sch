<?xml version="1.0" encoding="UTF-8"?>
  <!-- Draft Schematron rules for testSchema20261021.xsd (samp namespace v1.1) -->
  <!-- Ties the Analogue_Sample_Of relation type to the Analogue_Object inline resource. -->
<sch:schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" queryBinding="xslt2">

  <sch:title>Schematron using XPath 2.0</sch:title>

  <sch:ns uri="http://www.w3.org/2001/XMLSchema-instance" prefix="xsi"/>
  <sch:ns uri="http://pds.nasa.gov/pds4/pds/v1" prefix="pds"/>
  <sch:ns uri="http://pds.nasa.gov/pds4/samp/v1.1" prefix="samp"/>

  <!-- Resource_Link/Analogue_Sample_Of rule: the link must carry an inline Analogue_Object -->
  <sch:pattern>
    <sch:rule context="samp:Resource_Link[normalize-space(samp:relation_type) = 'Analogue_Sample_Of']">
      <sch:assert test="samp:Inline_Resource/samp:Analogue_Object">
        A Resource_Link with relation_type 'Analogue_Sample_Of' must provide the analogue
        description as a samp:Analogue_Object inside Inline_Resource.</sch:assert>
    </sch:rule>
  </sch:pattern>

  <!-- Analogue_Object rule: only allowed as the inline resource of an Analogue_Sample_Of link -->
  <sch:pattern>
    <sch:rule context="samp:Analogue_Object">
      <sch:assert test="parent::samp:Inline_Resource/parent::samp:Resource_Link[normalize-space(samp:relation_type) = 'Analogue_Sample_Of']">
        samp:Analogue_Object may only be used inside the Inline_Resource of a Resource_Link
        whose relation_type is 'Analogue_Sample_Of'.</sch:assert>
    </sch:rule>
  </sch:pattern>

</sch:schema>
