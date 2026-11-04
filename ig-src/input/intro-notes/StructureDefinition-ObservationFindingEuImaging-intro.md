{% include worknote.html text="One or more DICOM identifier codes used by this profile come from the temporary <code>MissingDicomTerminology</code> CodeSystem and must be replaced with the equivalents defined by the DICOM terminology IG once it is published." %}

This profile models a report finding as an Observation that can be referenced from a DiagnosticReport. It represents a finding observed during an imaging procedure.

### Guidance on `identifier:observationUid`

Observation UID (DICOM tag `0040,A171`) identifies an observation in DICOM. When available, it SHOULD be included in the corresponding FHIR Observation using the `identifier:observationUid` slice.

#### Examples

- [Pulmonary embolism finding](Observation-CtWorkflowFinding.html): an acute pulmonary embolism finding identified by its DICOM Observation UID and linked to the order.

See the [CT pulmonary angiography](example-ct-pulmonary-angiography.html) scenario for these examples in context. The [Examples](examples.html) page gives an overview of all example scenarios.
