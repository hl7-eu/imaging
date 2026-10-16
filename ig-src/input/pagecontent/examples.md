{% include variable-definitions.md %}

This section shows how the profiles in this guide work together. The examples are grouped into scenarios and focused sets:

- A **scenario** is an end-to-end clinical story about one patient and one imaging examination. It follows the examination from the order to the final report. The resources in a scenario refer to each other, for example the order, the procedure, the imaging study, the findings, the key images and the report. A scenario shows how the profiles are used together in a realistic workflow.
- A **focused set** is a small group of examples that shows one specific mechanism of this guide. The set does not tell a complete clinical story. Its examples are chosen to show the variations of that mechanism side by side. Examples are the replacement and retraction of a report, or radiation dose summaries for different modalities. Some examples in a set reuse resources from a scenario.

Read a scenario to understand how the profiles fit together. Read a focused set to understand how one feature works.

Every profile in this guide has at least one example. The intro of each profile links to its examples and to the scenarios that use them.

### Scenarios

| Scenario | Description | Main profiles shown |
|---|---|---|
| [Unstructured report](example-unstructured.html) | Imaging report with renderable content and the minimal amount of structured metadata. | DiagnosticReport (minimal metadata), DocumentReference |
| [Semi-structured report](example-semi-structured.html) | Knee imaging report that combines structured elements with narrative findings and an impression. | Composition, DiagnosticReport, ImagingStudy |
| [Structured report](example-structured.html) | Ultrasound report that uses many of the structured data elements, including patient history observations and findings. | Composition, DiagnosticReport, ImagingStudy, finding Observations |
| [CT pulmonary angiography](example-ct-pulmonary-angiography.html) | Complete workflow from order to report for a suspected pulmonary embolism, including key images, an SR instance and the radiation dose. | ServiceRequest, ImagingStudy, Procedure, ImagingSelection, key images, radiation dose, Composition, DiagnosticReport |
| [Obstetric ultrasound](example-obstetric-ultrasound.html) | Second-trimester anomaly scan with the gestational age and a selection of fetal biometry images. | ServiceRequest, ImagingStudy, gestational age, ImagingSelection |
{: .grid}

### Focused sets

| Set | Description | Main profiles shown |
|---|---|---|
| [Report succession](example-report-lifecycle-and-dose.html#report-succession) | Replacement and retraction of a previously issued report. | DiagnosticReport, Composition |
| [Radiation dose](example-report-lifecycle-and-dose.html#radiation-dose) | Radiation dose summaries for CT, fluoroscopy and plain radiography. | Radiation dose Observation |
{: .grid}

The [Artifacts](artifacts.html) page lists all example instances.

Each example's Narrative Content tab includes notes linking to its scenario or focused set. For shared resources, the notes also list the scenarios and sets that reuse the resource, including through references from other examples. These notes describe example membership; they do not form part of the resource's FHIR narrative.

Please note that these examples illustrate the way this IG can be used to create imaging reports. No claim or guarantee is made about the clinical validity of the choices.
