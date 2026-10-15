Use this profile when exchanging an imaging report as a FHIR document. The document Bundle requires a Composition that renders the report, a DiagnosticReport carrying the report content, and the patient. It can also include related ImagingStudy resources, requested or performed procedures, findings, key images, practitioners, organizations, and the original rendered report as a Binary.

The Bundle requires an identifier. When Organization references are present, the Organization performing the DiagnosticReport must match the Organization authoring the Composition; both may be absent.
