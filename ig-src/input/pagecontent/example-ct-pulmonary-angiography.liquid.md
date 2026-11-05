{% raw %}{% include variable-definitions.md %}{% endraw %}
{% if isR5 %}{% assign selType = "ImagingSelection" %}{% else %}{% assign selType = "Basic" %}{% endif %}
{% if isR5 %}{% assign imageType = "DocumentReference" %}{% else %}{% assign imageType = "Media" %}{% endif %}

### CT pulmonary angiography

This scenario follows one imaging workflow from order to report. It shows how the order, the acquisition, the findings and the report link to each other. It is also the reference example for most profiles in this guide.

A patient arrives at the emergency department with acute dyspnoea. The emergency physician orders a contrast-enhanced CT pulmonary angiography (CTPA) to rule out pulmonary embolism. The patient has a known allergy to iodinated contrast media and develops mild urticaria after the contrast injection. The CT scanner acquires the study and produces a DICOM radiation dose structured report. The radiologist compares the study with an earlier chest CT and finds an acute pulmonary embolism in the right lower lobe. The radiologist phones the emergency physician with the critical result and recommends anticoagulation with follow-up in the thrombosis clinic.

The scenario reuses the patient, author and organization of the [structured report example](example-structured.html).

#### Resource relationships

The diagram shows the resources of the scenario and the references between them. Each box links to the example. For readability, the reference from each resource to the patient is not drawn. The minimal metadata report and the narrative report attachment are not shown in this overview; they reuse the same order, study and findings, and appear in the section diagrams below.

<div class="diagram">
{% raw %}{% include example-ct-pulmonary-angiography.svg %}{% endraw %}
</div>

Each section below repeats the report and the patient, and shows only the resources and references of that section.

#### Order and context

<div class="diagram">
{% raw %}{% include example-ct-pulmonary-angiography-order-context.svg %}{% endraw %}
</div>

| Example | Profile | Role in the scenario |
|---|---|---|
| [Acute dyspnoea](Condition-CtWorkflowDyspnoea.html) | Condition | Presenting complaint and reason for the request. |
| [CTPA order](ServiceRequest-CtWorkflowOrder.html) | [Order](StructureDefinition-ServiceRequestOrderEuImaging.html) | Order with the accession number and clinical reason. |
| [Contrast allergy](AllergyIntolerance-CtWorkflowContrastAllergy.html) | AllergyIntolerance | Known allergy to iodinated contrast media. |
{: .grid}

#### Acquisition

<div class="diagram">
{% raw %}{% include example-ct-pulmonary-angiography-acquisition.svg %}{% endraw %}
</div>

| Example | Profile | Role in the scenario |
|---|---|---|
| [CT scanner](Device-CtWorkflowScanner.html) | [Device](StructureDefinition-DeviceEuImaging.html) | Scanner that performed the acquisition. |
| [CTPA procedure](Procedure-CtWorkflowProcedure.html) | [Procedure](StructureDefinition-ProcedureEuImaging.html) | Performed procedure, with a healthcare-professional performer and a device performer. |
| [CTPA study](ImagingStudy-CtWorkflowImagingStudy.html) | [ImagingStudy](StructureDefinition-ImagingStudyEuImaging.html) | Acquired study, with all performer roles and instance-level details. |
| [Prior chest CT](ImagingStudy-CtWorkflowPriorImagingStudy.html) | [ImagingStudy](StructureDefinition-ImagingStudyEuImaging.html) | Earlier study used for comparison. |
| [Contrast reaction](AdverseEvent-CtWorkflowContrastReaction.html) | [AdverseEvent](StructureDefinition-AdverseEventEuImaging.html) | Mild urticaria after contrast injection, with the procedure as suspect entity and the allergy as contributing history. |
| [Dose SR instance]({{selType}}-CtWorkflowDoseSrSelection.html) | [SR instance selection](StructureDefinition-SrInstanceImagingSelectionEuImaging.html) | Reference to the DICOM X-Ray Radiation Dose SR object. |
| [Radiation dose](Observation-CtWorkflowRadiationDose.html) | [Radiation dose](StructureDefinition-ObservationRadiationDoseEuImaging.html) | Dose summary linked to the order, procedure, scanner and source study. |
{: .grid}

#### Findings and key images

<div class="diagram">
{% raw %}{% include example-ct-pulmonary-angiography-findings.svg %}{% endraw %}
</div>

| Example | Profile | Role in the scenario |
|---|---|---|
| [Pulmonary embolism finding](Observation-CtWorkflowFinding.html) | [Finding](StructureDefinition-ObservationFindingEuImaging.html) | Finding identified by its DICOM Observation UID. |
| [Key image]({{selType}}-CtWorkflowKeyImageSelection.html) | [Key image selection](StructureDefinition-ImagingSelectionKeyImageEuImaging.html) | Key image showing the filling defect. |
| [Key image rendering]({{imageType}}-CtWorkflowKeyImageDocRef.html) | [Key image {{imageType}}](StructureDefinition-{{imageType}}KeyImageEuImaging.html) | Rendered JPEG of the key image. |
| [Narrative report](Observation-CtWorkflowNarrative.html) | [Narrative report](StructureDefinition-ObservationNarrativeReport.html) | Report text with XHTML and Markdown renderings. |
| [Narrative report as PDF](Observation-CtWorkflowNarrativeAttachment.html) | [Narrative report](StructureDefinition-ObservationNarrativeReport.html) | The same narrative conveyed as a PDF attachment. |
{: .grid}

The report links to both the selected DICOM image and its JPEG rendering through `Composition.section[findings].entry[image]`. These references complement the finding in `DiagnosticReport.result`; images are not results in that element.

#### Communication and follow-up

<div class="diagram">
{% raw %}{% include example-ct-pulmonary-angiography-communication.svg %}{% endraw %}
</div>

| Example | Profile | Role in the scenario |
|---|---|---|
| [Critical result call](Communication-CtWorkflowCriticalResultCall.html) | Communication | Phone notification of the pulmonary embolism to the referring physician. |
| [Anticoagulation follow-up](ServiceRequest-CtWorkflowFollowUp.html) | ServiceRequest | Recommendation that follows from the report. |
{: .grid}

#### Report

<div class="diagram">
{% raw %}{% include example-ct-pulmonary-angiography-report.svg %}{% endraw %}
</div>

| Example | Profile | Role in the scenario |
|---|---|---|
| [CTPA report](DiagnosticReport-CtWorkflowDiagnosticReport.html) | [DiagnosticReport](StructureDefinition-DiagnosticReportEuImaging.html) | Complete report that links all the resources above. |
| [CTPA report document](Composition-CtWorkflowComposition.html) | [Composition](StructureDefinition-CompositionEuImaging.html) | Document view of the report with all report sections, a legal authenticator and a device result validator. |
| [CTPA report metadata](DiagnosticReport-CtWorkflowMinimalMetadataReport.html) | [Minimal metadata](StructureDefinition-DiagnosticReportEuImagingMinimalMetadata.html) | Metadata-only view, as used when a system exchanges report metadata without the full content. |
{: .grid}

#### R4 and R5 differences

{% if isR5 %}
In this R5 version, the key image and the dose SR instance are `ImagingSelection` resources, and the JPEG rendering is a `DocumentReference`. The narrative PDF is carried in `Observation.valueAttachment`.
{% else %}
FHIR R4 has no `ImagingSelection` resource. In this R4 version, the key image and the dose SR instance are `Basic` resources that carry the R5 `ImagingSelection` content in cross-version extensions. The JPEG rendering is a `Media` resource. The narrative PDF is carried by the R5 `Observation.value` cross-version extension on `Observation`. The report links to the order through the accession number, using an extension on `DiagnosticReport.basedOn`.
{% endif %}

The [cross-version analysis](cross-version-analysis.html) describes all differences between the R4 and R5 versions of this guide.

Please note that this example illustrates how this IG can be used. No claim or guarantee is made about the clinical validity of the choices.
