# Regression Test Directory

Test products should go here. See ldd-template repo for examples: https://github.com/pds-data-dictionaries/ldd-template/tree/master/test
## Files

These are still the template examples for the `example` namespace. They need to
be replaced with SAMP test labels.

* **[test1_VALID.xml](test1_VALID.xml)**: Product_Observational label with an
  `example:My_First_LDD` block where `my_first_attribute` is `1`. Expected to
  pass validation.
* **[test1_FAIL.xml](test1_FAIL.xml)**: the same label with
  `my_first_attribute` set to `foo`, which is not a valid ASCII_Integer.
  Expected to fail validation.
* **[No.Data](No.Data)**: empty placeholder data file referenced by the test
  labels' `file_name`.

The `_VALID` / `_FAIL` filename suffix tells CI the expected result. Test labels
must not contain `schemaLocation` or `xml-model` schematron references; the
pipeline adds them.
