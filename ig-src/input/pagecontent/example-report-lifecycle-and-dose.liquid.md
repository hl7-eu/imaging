{% raw %}{% include variable-definitions.md %}{% endraw %}

### Report lifecycle and radiation dose

The examples on this page are focused sets rather than complete scenarios. Each one shows a single feature of this guide. They reuse supporting resources from the [structured report](example-structured.html) and [semi-structured report](example-semi-structured.html) scenarios; the notes on each example identify its memberships.

#### Report succession

An Imaging Report is never edited in place. When a report is corrected or withdrawn, a new report is issued and replaces the previous one. The [Imaging Report](imaging-report.html#imaging-report-succession-management) page describes these rules, which follow the FHIR Clinical Document succession management. This guide allows replacement and retraction, but not addenda.

| Example | Profile | Role in the scenario |
|---|---|---|
| [Replacement report](DiagnosticReport-ImagingReportReplacementExample.html) | [DiagnosticReport](StructureDefinition-DiagnosticReportEuImaging.html) | Report with status `amended`. It replaces a previously issued report. |
| [Replacement composition](Composition-ImagingReportReplacementComposition.html) | [Composition](StructureDefinition-CompositionEuImaging.html) | Complete new report content with status `final`. A `relatesTo` entry of type `replaces` points to the identifier of the previous document. |
| [Retraction report](DiagnosticReport-ImagingReportRetractionExample.html) | [DiagnosticReport](StructureDefinition-DiagnosticReportEuImaging.html) | Report with status `entered-in-error`. It withdraws a report that was issued in error. |
| [Retraction composition](Composition-ImagingReportRetractionComposition.html) | [Composition](StructureDefinition-CompositionEuImaging.html) | Empty report with status `entered-in-error` and a short explanatory narrative. It also replaces the previous document. |
{: .grid}

The previous report is identified by its document identifier, not by a resource reference, because it is normally exchanged as a separate document. {% if isR5 %}In R5, the identifier is carried in `relatesTo.resourceReference.identifier`.{% else %}In R4, the identifier is carried in `relatesTo.targetIdentifier`.{% endif %}

The diagrams below show the succession examples and the references between them, one for replacement and one for retraction. Each box links to the example. The dotted lines are identifier-based references to the previous report.

The following shows a report that replaces a previous report (replacement).

<div class="diagram">
{% raw %}{% include example-report-replacement.svg %}{% endraw %}
</div>

An example of a report that is retracted is shown below.

<div class="diagram">
{% raw %}{% include example-report-retraction.svg %}{% endraw %}
</div>

#### Radiation dose

The radiation dose Observation summarises the dose that the patient received during an examination that uses ionising radiation. The examples below each give the summary for a different modality.

| Example | Profile | Role in the scenario |
|---|---|---|
| [CT dose](Observation-ObservationRadiationDoseCtExample.html) | [Radiation dose](StructureDefinition-ObservationRadiationDoseEuImaging.html) | Dose summary for a computed tomography examination. |
| [Fluoroscopy dose](Observation-ObservationRadiationDoseFluoroExample.html) | [Radiation dose](StructureDefinition-ObservationRadiationDoseEuImaging.html) | Dose summary for a fluoroscopy examination. |
| [Plain radiography dose](Observation-ObservationRadiationDoseXrayExample.html) | [Radiation dose](StructureDefinition-ObservationRadiationDoseEuImaging.html) | Dose summary for a plain radiography examination. |
{: .grid}

The diagram shows the dose examples and their patients. Each box links to the example. The dotted lines are identifier-based references to the DICOM study from which the dose was derived.

<div class="diagram">
{% raw %}{% include example-radiation-dose.svg %}{% endraw %}
</div>

The [CT pulmonary angiography](example-ct-pulmonary-angiography.html) scenario shows a [radiation dose Observation](Observation-CtWorkflowRadiationDose.html) in the context of a complete report.

Please note that these examples illustrate how this IG can be used. No claim or guarantee is made about the clinical validity of the choices.
