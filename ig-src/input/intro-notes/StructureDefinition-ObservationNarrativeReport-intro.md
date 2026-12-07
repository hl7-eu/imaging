Most radiology reports still contain unstructured, dictated or free-text content. `ObservationNarrativeReport` preserves the source data for that narrative as an Observation, complementing the human-readable content in the Composition.

### Relationship to Composition and DiagnosticReport

The applied resolution of [FHIR-56725](https://jira.hl7.org/browse/FHIR-56725) requires unstructured narrative text to appear in each applicable `Composition.section[].text`. If a report has no separate sections, the full report text is placed in `Composition.section[report].text`. The source data for that text is represented in an `ObservationNarrativeReport` and referenced from `DiagnosticReportEuImaging.result`.

This applies to narrative findings, impressions, indications, technique text, or other source narrative present in a report. Keep the Composition text and Observation value consistent. Structured facts such as a performed procedure code and time remain in their appropriate resources rather than being restated as narrative source data.

Composition section-entry constraints still apply. The findings and full-report sections permit `ObservationNarrativeReport` entries; narrower section slices may not. In those cases, keep the narrative in `section.text` and reference its source Observation through `DiagnosticReport.result`.

For the full report-level guidance, see [Representing unstructured text (narrative) in the report](StructureDefinition-BundleReportEuImaging.html#representing-unstructured-narrative-text-in-the-report).

### Version-specific value representation

R5 supports `valueString` and `valueAttachment` directly. R4 uses `valueString`; an R5 cross-version extension on the value can carry an Attachment. Both versions also support rendering extensions for XHTML or Markdown content when the narrative value is a string.