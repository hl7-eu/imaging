{% raw %}{% include variable-definitions.md %}{% endraw %}
{% if isR5 %}{% assign selType = "ImagingSelection" %}{% else %}{% assign selType = "Basic" %}{% endif %}

### Obstetric ultrasound

This scenario shows the pregnancy-related parts of this guide. It covers an obstetric order with pregnancy as supporting information, the gestational age at the time of the examination and a selection of images from the study.

A pregnant patient is referred for the routine second-trimester anomaly scan. The referring physician orders an obstetric ultrasound and records the pregnancy as supporting information on the order. The sonographer acquires the ultrasound study at 20 weeks of gestation and selects two fetal biometry images for the report.

The scenario stops before the report is written. The [CT pulmonary angiography](example-ct-pulmonary-angiography.html) and [structured report](example-structured.html) scenarios show how these resources are referenced from a report.

#### Resource relationships

The diagram shows the resources of the scenario and the references between them. Each box links to the example.

<div class="diagram">
{% raw %}{% include example-obstetric-ultrasound.svg %}{% endraw %}
</div>

#### Patient and order

| Example | Profile | Role in the scenario |
|---|---|---|
| [Pregnant patient](Patient-ObstetricUsPatient.html) | Patient | Patient who is examined. |
| [Anomaly scan order](ServiceRequest-ObstetricUsOrder.html) | [Order](StructureDefinition-ServiceRequestOrderEuImaging.html) | Obstetric ultrasound order with the accession number, pregnancy as reason and pregnancy status as supporting information. |
{: .grid}

#### Acquisition and results

| Example | Profile | Role in the scenario |
|---|---|---|
| [Anomaly scan study](ImagingStudy-ObstetricUsImagingStudy.html) | [ImagingStudy](StructureDefinition-ImagingStudyEuImaging.html) | Ultrasound study, linked to the order through the accession number. |
| [Gestational age](Observation-ObstetricUsGestationalAge.html) | [Gestational age](StructureDefinition-ObservationGestationalAgeEuImaging.html) | Gestational age of 20 weeks at the time of the scan. |
| [Fetal biometry images]({{selType}}-ObstetricUsBiometrySelection.html) | [ImagingSelection](StructureDefinition-ImagingSelectionEuImaging.html) | Selection of two ultrasound images from the study. |
{: .grid}

#### R4 and R5 differences

{% if isR5 %}
In this R5 version, the fetal biometry images are an `ImagingSelection` resource. The pregnancy status is a `supportingInfo` slice on the order that carries a code.
{% else %}
FHIR R4 has no `ImagingSelection` resource. In this R4 version, the fetal biometry images are a `Basic` resource that carries the R5 `ImagingSelection` content in cross-version extensions. FHIR R4 `ServiceRequest.supportingInfo` can only hold a reference, so the pregnancy status is carried in an extension with a code.
{% endif %}

The [cross-version analysis](cross-version-analysis.html) describes all differences between the R4 and R5 versions of this guide.

Please note that this example illustrates how this IG can be used. No claim or guarantee is made about the clinical validity of the choices.
