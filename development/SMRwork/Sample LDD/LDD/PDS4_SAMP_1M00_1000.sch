<?xml version="1.0" encoding="UTF-8"?>
  <!-- PDS4 Schematron for Name Space Id:samp  Version:1.0.0.0 - Thu Oct 08 09:27:04 CEST 2026 -->
  <!-- Generated from the PDS4 Information Model Version 1.22.0.0 - System Build 14.1 -->
  <!-- *** This PDS4 schematron file is an operational deliverable. *** -->
<sch:schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" queryBinding="xslt2">

  <sch:title>Schematron using XPath 2.0</sch:title>

  <sch:ns uri="http://www.w3.org/2001/XMLSchema-instance" prefix="xsi"/>
  <sch:ns uri="http://pds.nasa.gov/pds4/pds/v1" prefix="pds"/>
  <sch:ns uri="http://pds.nasa.gov/pds4/samp/v1" prefix="samp"/>

		   <!-- ================================================ -->
		   <!-- NOTE:  There are two types of schematron rules.  -->
		   <!--        One type includes rules written for       -->
		   <!--        specific situations. The other type are   -->
		   <!--        generated to validate enumerated value    -->
		   <!--        lists. These two types of rules have been -->
		   <!--        merged together in the rules below.       -->
		   <!-- ================================================ -->
  <sch:pattern>
    <sch:rule context="(Mineral | Element | Isotope | Organic_Molecule)">
      <sch:assert test="(symbol and name) or (not(symbol) and not(name))">
        <title>(Mineral | Element | Isotope | Organic_Molecule)/Rule</title>
        Name and symbol (according to IMA-CNMNC approved mineral symbols, doi:10.1180/mgm.2021.43) must be provided in the class when used.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="Bulk_Composition">
      <sch:assert test="Mineral_Composition or Elemental_Composition or Isotopic_Composition or Organic_Composition">
        <title>Bulk_Composition/Rule</title>
        At least one of (Mineral_Composition, Elemental_Composition, Isotopic_Composition, or Organic_Composition) must be provided in the Bulk_Composition class.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="Granularity">
      <sch:assert test="grain_size or grain_sorting or grain_shape">
        <title>Granularity/Rule</title>
        The Granularity class must at least have one of the grain_size, grain_sorting, or grain_shape attributes used.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="Mineral | Element | Isotope | Organic_Molecule">
      <sch:assert test="abundance_volume_percent or abundance_weight_percent or abundance_classification">
        <title>Mineral | Element | Isotope | Organic_Molecule/Rule</title>
        At least one type of abundance among abundance_volume_percent, abundance_weight_percent, and abundance_classification must be provided when using the class.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="Sample">
      <sch:assert test="not(material_formation_pathway = 'Synthetic') or (Synthetic_Sample_Context and not(Natural_Sample_Context))">
        <title>Sample/Rule</title>
        The Synthetic_Sample_Context class must be used for synthetic samples and should not co-exist with the Natural_Sample_Context class.</sch:assert>
      <sch:assert test="not(material_formation_pathway != 'Synthetic') or (Natural_Sample_Context and not(Synthetic_Sample_Context))">
        <title>Sample/Rule</title>
        The Natural_Sample_Context class must be used for natural samples and should not co-exist with the Synthetic_Sample_Context class.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="Sample_Characteristics">
      <sch:assert test="Bulk_Composition or Texture">
        <title>Sample_Characteristics/Rule</title>
        At least one of the Bulk_Composition class or the Texture class must be used with the Sample_Characteristics class.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="Sample_Identification[material_formation_pathway eq 'Natural']">
      <sch:assert test="material_provenance = ('Meteorite', 'Collected Sample', 'Returned Sample')">
        <title>Sample_Identification[material_formation_pathway eq 'Natural']/Rule</title>
        The material_provenance must be one of 'Meteorite', 'Collected Sample', 'Returned Sample' if the sample origin is 'Natural'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="Sample_Identification[material_formation_pathway eq 'Synthetic']">
      <sch:assert test="material_provenance = 'Laboratory'">
        <title>Sample_Identification[material_formation_pathway eq 'Synthetic']/Rule</title>
        The material_provenance must be 'Laboratory' if the sample origin is 'Synthetic'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="Sample_Identification[material_provenance eq 'Meteorite'] | Sample_Identification[material_provenance eq 'Collected Sample'] | Sample_Identification[material_provenance eq 'Returned Sample']">
      <sch:assert test="material_formation_pathway = 'Natural'">
        <title>Sample_Identification[material_provenance eq 'Meteorite'] | Sample_Identification[material_provenance eq 'Collected Sample'] | Sample_Identification[material_provenance eq 'Returned Sample']/Rule</title>
        If the material_provenance is one of 'Meteorite', 'Collected Sample', 'Returned Sample', then sample origin is 'Natural'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="Texture">
      <sch:assert test="Granularity or crystallinity or crystal_size_relations or spatial_orientation or deformation">
        <title>Texture/Rule</title>
        The Texture class must at least have one of the crystallinity, crystal_size_relations, spatial_orientation or deformation attributes used, or the Granularity class used.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Analogue_Sample_Of/samp:analogue_feature">
      <sch:assert test=". = ('Biosignatures', 'Formation process', 'Geochemical composition', 'Mechanical properties/engineering constraints', 'Mineral composition', 'Organic content', 'Texture')">
        <title>samp:Analogue_Sample_Of/samp:analogue_feature/samp:analogue_feature</title>
        The attribute samp:Analogue_Sample_Of/samp:analogue_feature must be equal to one of the following values 'Biosignatures', 'Formation process', 'Geochemical composition', 'Mechanical properties/engineering constraints', 'Mineral composition', 'Organic content', 'Texture'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Element/samp:abundance_classification">
      <sch:assert test=". = ('Major', 'Minor', 'Presence', 'Trace')">
        <title>samp:Element/samp:abundance_classification/samp:abundance_classification</title>
        The attribute samp:Element/samp:abundance_classification must be equal to one of the following values 'Major', 'Minor', 'Presence', 'Trace'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Geological_Context/samp:sampling_site_context">
      <sch:assert test=". = ('Alteration front', 'Deltaic deposit', 'Epiclastic deposits', 'Evaporitic layer', 'Fluvial deposit', 'Glacial deposit', 'Hydrothermal deposit', 'Igneous intrusion', 'Lacustrine deposit', 'Lava flow', 'Marine deposit', 'Metamorphic complex', 'Pyroclastic deposit', 'Sand sheet', 'Sedimentary layer', 'Weathering front')">
        <title>samp:Geological_Context/samp:sampling_site_context/samp:sampling_site_context</title>
        The attribute samp:Geological_Context/samp:sampling_site_context must be equal to one of the following values 'Alteration front', 'Deltaic deposit', 'Epiclastic deposits', 'Evaporitic layer', 'Fluvial deposit', 'Glacial deposit', 'Hydrothermal deposit', 'Igneous intrusion', 'Lacustrine deposit', 'Lava flow', 'Marine deposit', 'Metamorphic complex', 'Pyroclastic deposit', 'Sand sheet', 'Sedimentary layer', 'Weathering front'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Granularity/samp:grain_shape">
      <sch:assert test=". = ('Angular', 'Rounded', 'Sub-angular', 'Sub-rounded')">
        <title>samp:Granularity/samp:grain_shape/samp:grain_shape</title>
        The attribute samp:Granularity/samp:grain_shape must be equal to one of the following values 'Angular', 'Rounded', 'Sub-angular', 'Sub-rounded'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Granularity/samp:grain_size">
      <sch:assert test=". = ('Coarse-clastic', 'Coarse-grained', 'Fine-clastic', 'Fine-grained', 'Glassy', 'Medium-clastic', 'Medium-grained', 'Very coarse-grained')">
        <title>samp:Granularity/samp:grain_size/samp:grain_size</title>
        The attribute samp:Granularity/samp:grain_size must be equal to one of the following values 'Coarse-clastic', 'Coarse-grained', 'Fine-clastic', 'Fine-grained', 'Glassy', 'Medium-clastic', 'Medium-grained', 'Very coarse-grained'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Granularity/samp:grain_sorting">
      <sch:assert test=". = ('Equigranular', 'Inequigranular', 'Lithic fragments', 'Moderately-sorted', 'Monomineral', 'Polymineral', 'Poorly-sorted', 'Very Poorly-sorted', 'Very well-sorted', 'Well-sorted')">
        <title>samp:Granularity/samp:grain_sorting/samp:grain_sorting</title>
        The attribute samp:Granularity/samp:grain_sorting must be equal to one of the following values 'Equigranular', 'Inequigranular', 'Lithic fragments', 'Moderately-sorted', 'Monomineral', 'Polymineral', 'Poorly-sorted', 'Very Poorly-sorted', 'Very well-sorted', 'Well-sorted'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Isotope/samp:abundance_classification">
      <sch:assert test=". = ('Major', 'Minor', 'Presence', 'Trace')">
        <title>samp:Isotope/samp:abundance_classification/samp:abundance_classification</title>
        The attribute samp:Isotope/samp:abundance_classification must be equal to one of the following values 'Major', 'Minor', 'Presence', 'Trace'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Mineral/samp:abundance_classification">
      <sch:assert test=". = ('Major', 'Minor', 'Presence', 'Trace')">
        <title>samp:Mineral/samp:abundance_classification/samp:abundance_classification</title>
        The attribute samp:Mineral/samp:abundance_classification must be equal to one of the following values 'Major', 'Minor', 'Presence', 'Trace'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Mineral/samp:mineral_type">
      <sch:assert test=". = ('1:1 Clay Mineral subgroup', '2:1 Clay Mineral subgroup', 'Alkali Feldspar series', 'Allanite group', 'Amphibole group', 'Anhydrous Carbonate', 'Anhydrous Sulfate', 'Arsenate', 'Borate', 'Ca Pyroxene subgroup', 'Carbide', 'Carbonate', 'Carbonate with Hydroxyl or Halogen', 'Chromate', 'Clay Mineral group', 'Diaplectic Glass', 'Epidote group', 'Feldspar group', 'Feldspathoid', 'Garnet group', 'Halide', 'High Pressure Polymorph', 'Hydrated Carbonate', 'Hydrocarbon', 'Hydrous and Hydrated Sulfate', 'Hydroxide', 'Low-Ca Pyroxene subgroup', 'Mica group', 'Molybdate', 'Native element', 'Nitrate', 'Nitride', 'Olivine group', 'Oxide', 'Phosphate', 'Phosphate with H2O', 'Phosphate with additional ions other than H2O', 'Phosphate without additional ions', 'Phosphide', 'Phyllosilicate group', 'Plagioclase Feldspar series', 'Pyroxene group', 'Pyroxenoid group', 'Salt of organic acid', 'Selenate', 'Serpentine group', 'Silica group', 'Silicide', 'Spinel', 'Sulfate', 'Sulfide', 'Sulfosalt', 'Tellurate', 'Tourmaline group', 'Unclassified', 'X2O Oxide', 'X2O3 Oxide', 'XO Oxide', 'XO2 Oxide', 'Zeolite', 'Zircon group')">
        <title>samp:Mineral/samp:mineral_type/samp:mineral_type</title>
        The attribute samp:Mineral/samp:mineral_type must be equal to one of the following values '1:1 Clay Mineral subgroup', '2:1 Clay Mineral subgroup', 'Alkali Feldspar series', 'Allanite group', 'Amphibole group', 'Anhydrous Carbonate', 'Anhydrous Sulfate', 'Arsenate', 'Borate', 'Ca Pyroxene subgroup', 'Carbide', 'Carbonate', 'Carbonate with Hydroxyl or Halogen', 'Chromate', 'Clay Mineral group', 'Diaplectic Glass', 'Epidote group', 'Feldspar group', 'Feldspathoid', 'Garnet group', 'Halide', 'High Pressure Polymorph', 'Hydrated Carbonate', 'Hydrocarbon', 'Hydrous and Hydrated Sulfate', 'Hydroxide', 'Low-Ca Pyroxene subgroup', 'Mica group', 'Molybdate', 'Native element', 'Nitrate', 'Nitride', 'Olivine group', 'Oxide', 'Phosphate', 'Phosphate with H2O', 'Phosphate with additional ions other than H2O', 'Phosphate without additional ions', 'Phosphide', 'Phyllosilicate group', 'Plagioclase Feldspar series', 'Pyroxene group', 'Pyroxenoid group', 'Salt of organic acid', 'Selenate', 'Serpentine group', 'Silica group', 'Silicide', 'Spinel', 'Sulfate', 'Sulfide', 'Sulfosalt', 'Tellurate', 'Tourmaline group', 'Unclassified', 'X2O Oxide', 'X2O3 Oxide', 'XO Oxide', 'XO2 Oxide', 'Zeolite', 'Zircon group'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Natural_Sample_Context/samp:sampling_method">
      <sch:assert test=". = ('Float rock', 'From outcrop', 'From tallus', 'Manual Hammer')">
        <title>samp:Natural_Sample_Context/samp:sampling_method/samp:sampling_method</title>
        The attribute samp:Natural_Sample_Context/samp:sampling_method must be equal to one of the following values 'Float rock', 'From outcrop', 'From tallus', 'Manual Hammer'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Organic_Molecule/samp:abundance_classification">
      <sch:assert test=". = ('Major', 'Minor', 'Presence', 'Trace')">
        <title>samp:Organic_Molecule/samp:abundance_classification/samp:abundance_classification</title>
        The attribute samp:Organic_Molecule/samp:abundance_classification must be equal to one of the following values 'Major', 'Minor', 'Presence', 'Trace'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Sample_Classification/samp:material_constitution">
      <sch:assert test=". = ('Atmospheric', 'Liquid', 'Regolith', 'Rock', 'Single Particle')">
        <title>samp:Sample_Classification/samp:material_constitution/samp:material_constitution</title>
        The attribute samp:Sample_Classification/samp:material_constitution must be equal to one of the following values 'Atmospheric', 'Liquid', 'Regolith', 'Rock', 'Single Particle'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Sample_Classification/samp:material_state">
      <sch:assert test=". = ('Fluid', 'Solid')">
        <title>samp:Sample_Classification/samp:material_state/samp:material_state</title>
        The attribute samp:Sample_Classification/samp:material_state must be equal to one of the following values 'Fluid', 'Solid'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Sample_Identification/samp:material_formation_pathway">
      <sch:assert test=". = ('Natural', 'Synthetic')">
        <title>samp:Sample_Identification/samp:material_formation_pathway/samp:material_formation_pathway</title>
        The attribute samp:Sample_Identification/samp:material_formation_pathway must be equal to one of the following values 'Natural', 'Synthetic'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Sample_Identification/samp:material_provenance">
      <sch:assert test=". = ('Collected Sample', 'Laboratory', 'Meteorite', 'Returned Sample')">
        <title>samp:Sample_Identification/samp:material_provenance/samp:material_provenance</title>
        The attribute samp:Sample_Identification/samp:material_provenance must be equal to one of the following values 'Collected Sample', 'Laboratory', 'Meteorite', 'Returned Sample'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Sample_Identification/samp:material_type">
      <sch:assert test=". = ('Core', 'Core Piece', 'Inclusion', 'Rock', 'Rock Powder', 'TEM section', 'Thin Section')">
        <title>samp:Sample_Identification/samp:material_type/samp:material_type</title>
        The attribute samp:Sample_Identification/samp:material_type must be equal to one of the following values 'Core', 'Core Piece', 'Inclusion', 'Rock', 'Rock Powder', 'TEM section', 'Thin Section'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Sample_Identification/samp:material_weight">
      <sch:assert test="@unit = ('g', 'kg')">
        <title>samp:Sample_Identification/samp:material_weight/samp:material_weight</title>
        The attribute @unit must be equal to one of the following values 'g', 'kg'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Sample_Identifier/samp:identifier_source">
      <sch:assert test=". = ('IGSN', 'Project')">
        <title>samp:Sample_Identifier/samp:identifier_source/samp:identifier_source</title>
        The attribute samp:Sample_Identifier/samp:identifier_source must be equal to one of the following values 'IGSN', 'Project'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Site_Location/samp:depth">
      <sch:assert test="@unit = ('AU', 'Angstrom', 'cm', 'km', 'm', 'micrometer', 'mm', 'nm')">
        <title>samp:Site_Location/samp:depth/samp:depth</title>
        The attribute @unit must be equal to one of the following values 'AU', 'Angstrom', 'cm', 'km', 'm', 'micrometer', 'mm', 'nm'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Site_Location/samp:elevation">
      <sch:assert test="@unit = ('AU', 'Angstrom', 'cm', 'km', 'm', 'micrometer', 'mm', 'nm')">
        <title>samp:Site_Location/samp:elevation/samp:elevation</title>
        The attribute @unit must be equal to one of the following values 'AU', 'Angstrom', 'cm', 'km', 'm', 'micrometer', 'mm', 'nm'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Site_Location/samp:latitude">
      <sch:assert test="@unit = ('arcmin', 'arcsec', 'deg', 'hr', 'microrad', 'mrad', 'rad')">
        <title>samp:Site_Location/samp:latitude/samp:latitude</title>
        The attribute @unit must be equal to one of the following values 'arcmin', 'arcsec', 'deg', 'hr', 'microrad', 'mrad', 'rad'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Site_Location/samp:longitude">
      <sch:assert test="@unit = ('arcmin', 'arcsec', 'deg', 'hr', 'microrad', 'mrad', 'rad')">
        <title>samp:Site_Location/samp:longitude/samp:longitude</title>
        The attribute @unit must be equal to one of the following values 'arcmin', 'arcsec', 'deg', 'hr', 'microrad', 'mrad', 'rad'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Site_Location/samp:positive_longitude_direction">
      <sch:assert test=". = ('East', 'West')">
        <title>samp:Site_Location/samp:positive_longitude_direction/samp:positive_longitude_direction</title>
        The attribute samp:Site_Location/samp:positive_longitude_direction must be equal to one of the following values 'East', 'West'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Solid_Sample/samp:solid_sample_classification">
      <sch:assert test=". = ('Deep Planetary Interior Material', 'Glass', 'Igneous', 'Impactite', 'Metamorphic', 'Mineral', 'Organic', 'Primitive Solar System Material', 'Pyroclastic', 'Sedimentary Compacted', 'Sedimentary Uncompacted', 'Unknown')">
        <title>samp:Solid_Sample/samp:solid_sample_classification/samp:solid_sample_classification</title>
        The attribute samp:Solid_Sample/samp:solid_sample_classification must be equal to one of the following values 'Deep Planetary Interior Material', 'Glass', 'Igneous', 'Impactite', 'Metamorphic', 'Mineral', 'Organic', 'Primitive Solar System Material', 'Pyroclastic', 'Sedimentary Compacted', 'Sedimentary Uncompacted', 'Unknown'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Solid_Sample/samp:solid_sample_type">
      <sch:assert test=". = ('Amphibolite', 'Andesite', 'Anorthosite', 'Basalt', 'Basaltic Andesite', 'Breccia', 'Carbonaceous Chondrite', 'Chemical Sediment', 'Clastic', 'Conglomerate', 'Diorite', 'Eclogite', 'Gabbro', 'Gneiss', 'Granite', 'Granulite', 'Greenschist', 'Hornblendite', 'Iron Meteorite', 'Laterite', 'Limestone', 'Migmatite', 'Monzonite', 'Mud', 'Mudstone', 'Mylonite', 'Non-Carbonaceous Chondrite', 'Norite', 'Ordinary Chondrite', 'Organogenic Sediment', 'Peridotite', 'Phonolite', 'Phylite', 'Pyroxenite', 'Ryolite', 'Sand', 'Sandstone', 'Schist', 'Serpentinite', 'Siltstone', 'Trachite', 'Trachyandesite', 'Troctolite')">
        <title>samp:Solid_Sample/samp:solid_sample_type/samp:solid_sample_type</title>
        The attribute samp:Solid_Sample/samp:solid_sample_type must be equal to one of the following values 'Amphibolite', 'Andesite', 'Anorthosite', 'Basalt', 'Basaltic Andesite', 'Breccia', 'Carbonaceous Chondrite', 'Chemical Sediment', 'Clastic', 'Conglomerate', 'Diorite', 'Eclogite', 'Gabbro', 'Gneiss', 'Granite', 'Granulite', 'Greenschist', 'Hornblendite', 'Iron Meteorite', 'Laterite', 'Limestone', 'Migmatite', 'Monzonite', 'Mud', 'Mudstone', 'Mylonite', 'Non-Carbonaceous Chondrite', 'Norite', 'Ordinary Chondrite', 'Organogenic Sediment', 'Peridotite', 'Phonolite', 'Phylite', 'Pyroxenite', 'Ryolite', 'Sand', 'Sandstone', 'Schist', 'Serpentinite', 'Siltstone', 'Trachite', 'Trachyandesite', 'Troctolite'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Texture/samp:crystal_size_relations">
      <sch:assert test=". = ('Cemented', 'Equigranular', 'Heterogranular', 'Matrix-filled', 'Ophitic', 'Phyric', 'Poikilitic', 'Porphyric', 'Porphyroblastic')">
        <title>samp:Texture/samp:crystal_size_relations/samp:crystal_size_relations</title>
        The attribute samp:Texture/samp:crystal_size_relations must be equal to one of the following values 'Cemented', 'Equigranular', 'Heterogranular', 'Matrix-filled', 'Ophitic', 'Phyric', 'Poikilitic', 'Porphyric', 'Porphyroblastic'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Texture/samp:crystallinity">
      <sch:assert test=". = ('Amorphous', 'Aphanitic', 'Crystalline', 'Fibroblastic', 'Granoblastic', 'Holocrystalline', 'Hyaloclastic', 'Hypocrystalline', 'Hypohyaline', 'Lepidoblastic', 'Lithoclastic', 'Monomict', 'Polymict')">
        <title>samp:Texture/samp:crystallinity/samp:crystallinity</title>
        The attribute samp:Texture/samp:crystallinity must be equal to one of the following values 'Amorphous', 'Aphanitic', 'Crystalline', 'Fibroblastic', 'Granoblastic', 'Holocrystalline', 'Hyaloclastic', 'Hypocrystalline', 'Hypohyaline', 'Lepidoblastic', 'Lithoclastic', 'Monomict', 'Polymict'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Texture/samp:deformation">
      <sch:assert test=". = ('Brecciated', 'Cataclastic')">
        <title>samp:Texture/samp:deformation/samp:deformation</title>
        The attribute samp:Texture/samp:deformation must be equal to one of the following values 'Brecciated', 'Cataclastic'.</sch:assert>
    </sch:rule>
  </sch:pattern>
  <sch:pattern>
    <sch:rule context="samp:Texture/samp:spatial_orientation">
      <sch:assert test=". = ('Foliated', 'Imbrycation', 'Laminated', 'Linear', 'Massive', 'Miarolitic', 'Planar', 'Schist')">
        <title>samp:Texture/samp:spatial_orientation/samp:spatial_orientation</title>
        The attribute samp:Texture/samp:spatial_orientation must be equal to one of the following values 'Foliated', 'Imbrycation', 'Laminated', 'Linear', 'Massive', 'Miarolitic', 'Planar', 'Schist'.</sch:assert>
    </sch:rule>
  </sch:pattern>
</sch:schema>
