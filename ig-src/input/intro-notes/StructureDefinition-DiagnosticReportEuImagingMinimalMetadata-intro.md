This profile supports imaging report exchange when report metadata is available without a matching narrative Composition. It shares the common imaging report rules with [DiagnosticReport: Imaging Report](StructureDefinition-DiagnosticReportEuImaging.html), including required report identifiers and a patient subject, and support for structured clinical content.

Orders and imaging studies can be linked either by resource reference or by identifier alone. Identifier-only order links use an accession number; identifier-only study links use a Study Instance UID. This allows these links to be exchanged without requiring corresponding ServiceRequest or ImagingStudy resources.

Unlike DiagnosticReport: Imaging Report, this profile does not require a Composition link in FHIR R4. In FHIR R5, `DiagnosticReport.composition` is prohibited; use DiagnosticReport: Imaging Report when that link is present. Minimal metadata does not mean that findings or other structured report content are prohibited.

#### Examples

- [CTPA report metadata](DiagnosticReport-CtWorkflowMinimalMetadataReport.html): a metadata-only report in which the order and study are referenced both as resources and by accession number or Study Instance UID only.

See the [CT pulmonary angiography](example-ct-pulmonary-angiography.html) scenario for these examples in context. The [Examples](examples.html) page gives an overview of all example scenarios.
