This profile represents the report of an imaging study. It serves as the anchor for structured report content, such as findings, impressions, recommendations, and relevant clinical context, and links to a required [Composition: Imaging Report](StructureDefinition-CompositionEuImaging.html) for the report narrative. The link uses the composition extension in FHIR R4 and `DiagnosticReport.composition` in FHIR R5.

The profile requires report identifiers and a patient subject. It supports references to imaging studies and imaging orders, including the order carrying the accession number. Its status rules relate the report status to replacement and retraction information in the referenced Composition.

This profile follows the report-content organization described by [IHE Imaging Diagnostic Report (IDR)](https://build.fhir.org/ig/IHE/RAD.IDR/StructureDefinition-imaging-diagnosticreport.html). This guide defines its own extensions for comparison studies, patient history, imaging procedures, findings, impressions, recommendations and communications; it does not derive from the IHE IDR profile.

#### Examples

- [CTPA report](DiagnosticReport-CtWorkflowDiagnosticReport.html): a complete report linking the order, study, prior comparison study, procedure, radiation dose, contrast reaction, findings, key images, impression and recommendation.

See the [CT pulmonary angiography](example-ct-pulmonary-angiography.html) scenario and the [report succession](example-report-lifecycle-and-dose.html#report-succession) set for these examples in context. The [Examples](examples.html) page gives an overview of all example scenarios.
