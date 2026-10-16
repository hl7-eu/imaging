This profile models a report finding as an Observation that can be referenced from
a DiagnosticReport.

### Guidance on `identifier:observationUid`

Observation UID (DICOM tag `0040,A171`) identifies an observation in DICOM. When
available, it SHOULD be included in the corresponding FHIR Observation using the
`identifier:observationUid` slice.

#### Examples

- [Pulmonary embolism finding](Observation-CtWorkflowFinding.html): an acute pulmonary embolism finding identified by its DICOM Observation UID and linked to the order.

See the [CT pulmonary angiography](example-ct-pulmonary-angiography.html) scenario for these examples in context. The [Examples](examples.html) page gives an overview of all example scenarios.
