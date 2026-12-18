{% include variable-definitions.md %}
{% include profile-references.md %}

### Choosing the report Bundle profile

Use `BundleReportEuImaging` for Imaging Reports exchanged as a `document` Bundle containing structured report content, including a `Composition` and `DiagnosticReport`, as described in the [section-structured report format](data-formats.html#section-structured-report-with-processable-narrative).

Do not use this profile for reports exchanged only in renderable form with minimal metadata. Use the [BundleReportMinimalMetadataEuImaging](StructureDefinition-BundleReportMinimalMetadataEuImaging.html) profile for that collection Bundle format.

The imaging report represents a report made by a radiologist based on an imaging study.

### Overview

The figure below illustrates the structure of the Imaging Report.

{% include img.html img="imaging-report-overview.drawio.svg" caption="Figure 1: Imaging report overview" interactiveSvg=true %}

An Imaging Report is a FHIR Clinical Document that contains both a [[[DiagnosticReport]]] and a [[[Composition]]] resource.
The report uses the [[[DiagnosticReportEuImaging]]] to store the structured data. This resource might also include a rendered version of the document. The [[[CompositionEuImaging]]] resource is used to present a rendered version of the document as a FHIR document.
For more information on clinical document dynamics, see {{fhirClinicalDocuments}}.

As described by {{iheIDR}}, all radiology reports contain similar information. This specification reuses this subdivision to label the structured data (see [[[DiagnosticReportEuImaging]]]) and recommends it as the structure for sections defined in the [[[CompositionEuImaging]]].


#### Header

General information on the report. Most of the information elements in this part of the report overlap with other clinical reports. The document header includes information on the patient, source organization, author, attester and custodian of the report.

`Composition.author` identifies those responsible for the report content. An Imaging Report can have multiple authors, for example when radiologists from different specialties collaborate or when a resident and an attending radiologist both contribute to a report. The author should identify a healthcare professional. A Device may also identify the system used to generate the report. Device or Organization as the only author SHOULD only be used when a practitioner was not involved in the imaging acquisition or the practitioner is not known.

`Composition.attester[validator]` identifies a party that validates report results, while `Composition.attester[legalAuthenticator]` identifies a party taking legal responsibility for the document. These roles are distinct from authorship and should only be represented when they are known in the workflow. `Composition.custodian` identifies the organization responsible for maintaining the document.

| Composition element | Related DiagnosticReport element | Relationship |
|---|---|---|
| `author` (healthcare professional) | `resultsInterpreter[author]` | Identifies the primary interpreter; it does not necessarily represent every Composition author or contributor. |
| `authoringDevice` | None specified in this guide | Identifies the system used to generate the Composition. |
| `author` (Organization) | `performer[organization]` | Identifies the organization producing the report; this is not necessarily the Composition custodian. |
| `attester[validator]` | None specified in this guide | Records validation of results when that role is represented in the workflow. |
| `attester[legalAuthenticator]` | None specified in this guide | Records legal authentication when that role is represented in the workflow. |
| `custodian` | None specified in this guide | Identifies the organization maintaining the Composition document. |

Compositions may be assembled by a system at query time, including when source systems store only a `DiagnosticReport`. In these cases, do not assume that an attester or legal authenticator is present, and do not infer one from DiagnosticReport fields. Use the DiagnosticReport fields for the participant information they actually represent. For more information about document participants and dynamics, see {{fhirClinicalDocuments}}.

#### Document sections

##### Imaging Study

Information on the studies that this report is reporting on. It includes information such as the study identifiers, date and time the exam was done, the modalities used in the exam and the different series. In this implementation guide this is represented by the [[[ImagingStudyEuImaging]]] profile.

The amount of imaging study information available to the report creator varies by setting. Systems with full access to a PACS can populate the complete study metadata, while other systems (e.g. reports from dentistry, dermatology, or legacy systems) may know only part of it, or nothing at all. The following rules and use cases describe how to populate the imaging study information accordingly:

* The Study Instance UID SHALL be populated whenever it is known, as it is the key used to retrieve the imaging manifest ({{iheMADO}}) and the images.
* If the report creator knows that an entry in the PACS exists, it SHALL populate an [[[ImagingStudyEuImaging]]] resource with known identifiers (Study Instance UID and/or Accession number) and any available study metadata (e.g. modality, anatomy, procedure code, date and time), and reference it in the model.
* When nothing about the study is known, `section[imagingstudy]` SHALL be present but empty, with `section.emptyReason` conveying why.

For a detailed description of the possible use cases and how to represent the imaging study information in each of them, see [Imaging study population use cases](design-considerations.html#imaging-study-population-use-cases).

##### Order

The order section contains information on the orders that resulted in the studies and this report. It includes information such as the Accession Number, the identity of the referring physician or organization, the indication for examination, and, ideally, additional patient context and specific clinical questions provided by the referring physician. Clinical questions are sometimes of the form “Follow-up X”, where X is an existing known finding (perhaps from a previous exam), or “Rule out X”, where X is a condition for which imaging input is requested on whether or not it is present. Indications are also, hopefully, provided to provide important clinical context to the imaging clinician, and to support assessment of the appropriateness of the order and/or billing. If indications are not present, they are sometimes sought out by imaging staff.

> Note: “Rule out X”, while somewhat helpful for the imaging clinician, can be problematic for billing since the symptoms that suggest the possible presence of the condition and establish the medical necessity of the imaging exam are implied, but not captured. Site practices increasingly deprecate such wording.

The requester and the imaging department may represent different stages of the workflow:

- The [[[ServiceRequestPlacerOrderEuImaging]]] represents the requester's Placer Order, including the clinical question or reason, requester, order date and requested orderable, which may be generic. It may carry a Placer Order ID (`PLAC`) and a Filler Order ID (`FILL`), but not an Accession Number.
- The [[[ImagingServiceRequestEuImaging]]] represents the department's Imaging Service Request, including the protocolled requested procedure and Accession Number (`ACSN`). It may also carry a Filler Order ID and Placer Order IDs.

The Placer Order ID, Filler Order ID and Accession Number are distinct identifiers. An Imaging Service Request SHALL reference each distinct Placer Order it fulfils using `basedOn`; multiple orders may be related in either direction. A Placer Order ID may be carried in `basedOn.identifier` and/or directly on the Imaging Service Request. If both identify the same order, they must agree; a direct identifier does not replace `basedOn`.

The Order section MAY reference at most one Placer Order and one Imaging Service Request. Further related Placer Orders can be followed through the Imaging Service Request's `basedOn` references when those resources are available; they are not necessarily included in the report. An identifier-only Order reference uses identifier type `PLAC` for a Placer Order or `ACSN` for an Imaging Service Request. Accession-number-based references from other resources target the Imaging Service Request.

If a department does not distinguish the two orders, one ServiceRequest conforming to [[[ImagingServiceRequestEuImaging]]] MAY represent both roles; it does not reference itself. The performed procedure is described separately in the Procedure section and can be more specific than the original requested orderable.

<a id="clinical-question-requirement"></a>
§clinical-question-capability:An imaging report producer SHALL be able to populate the clinical question on at least one of the two order profiles.§ §clinical-question-both:An imaging report producer SHOULD be able to populate the clinical question on both order profiles.§ For a producer supporting only the single-order workflow, the Imaging Service Request is the applicable profile. These are capabilities; they do not require the clinical question to be populated in every instance. See the [Xt-EHR clinical question](https://www.xt-ehr.eu/fhir/models/1.0.0/en/StructureDefinition-EHDSImagingReport-definitions.html#EHDSImagingReport.body.orderInformation.clinicalQuestion) and its [mapping](xtehr-mapping.html#xtehr-clinical-question).

##### History

This section includes patient history and other prior clinical details deemed relevant to the imaging study by the imaging clinician (e.g. pregnancy status, presence of metal implants, medication given prior imaging, etc.). Some information may be provided by the referring physician in the order, and more is extracted from the medical record by imaging staff, automated tools, or by the radiologist themselves. This information provides background for the imaging clinician, context for the contents of the report, and is sometimes relevant to billing and clinical guidelines. Potential sources include impressions or summaries of the clinical notes from the encounter where the imaging order was placed.

This section will typically include resources of the type `Observation`, `Condition`, `Device`, `MedicationAdministration`, `MedicationDispense` and/or `Device` but is not restricted to those.

##### Procedure

This section contains information such as the procedure type, the anatomy imaged, the date and time of the imaging examination, and the facility that performed it.

Also called Imaging technique, this section may describe the parameters that were used, details of any contrast media and/or radiopharmaceuticals administered, including concentration, volume, and route of administration, and any medications, and catheters or devices used.

The section can also describe preparation of the data produced by the procedure: Views, image sets, recons, reformats and post processing.

Radiation dose may also be described here; the text content and metrics may be constrained/formatted to meet local regulations.

The information in this section is typically more detailed than what is listed as the Order, and in fact may differ from the ordered exam based on the needs of the patient and the judgment of the imaging clinician.

Any deficiencies of the study may also be described here, such as whether the imaging was incomplete or if there were quality issues that prevented interpretation of some part of the study or otherwise compromise the sensitivity and specificity of the examination. In the event that a patient was unable to undergo imaging, for example due to claustrophobia or a seizure, a report might still be produced and this section would note that the exam was not performed and provide a reason.

While the actual instructions given to the patient are not typically listed in the report, some mention the fact that instructions were given, and perhaps that risks were discussed, and consent was obtained. Procedure notes from the technologist are typically captured elsewhere, but significant details such as adverse patient reactions, or things that may affect the quality of the study, may be included here.

Complications that occur during the procedure should be documented in this section. Examples include an adverse reaction to medication, a patient falling from the examination table, claustrophobia requiring multiple imaging attempts, post-biopsy bleeding, contrast extravasation due to IV misplacement, and artifact caused by an aneurysm clip. When a complication is represented as a structured adverse event, use the [[[AdverseEventEuImaging]]] profile and reference it from the Procedure section's adverse-event entry. Free-text descriptions may be included in `Composition.section[procedure].text`; when there is a large amount of information, subsections may be used to organize it.

Procedure details that may be required for billing are sometimes included here as well.

In this specification, this information is represented by the [[[ProcedureEuImaging]]] profile.

##### Comparison

This section is a list of other studies that were considered relevant by the imaging clinician. They are typically identified by type (modality, anatomy, exam type) and date. Findings from these studies and comparisons with the current study are typically woven into the next section (e.g. indicating no change, differentiating descriptions and/or measurements), although some of these studies may not be specifically mentioned in the findings. It is typically presumed that both the images and the report for each comparison study were available to the imaging clinician, however in some cases, such as for external priors, only the report or only the images were available, in which case that may be noted here.

In this specification a comparison study can be represented as an [[[ImagingStudyEuImaging]]] describing the full study or an [[[ImagingSelectionEuImaging]]] resource representing part of a study.

The comparison section MAY refer to content that is not stored in the same PACS or held by the same healthcare provider. Consequently, the receiver of the report MAY be prepared to fall back to national or cross-national searches to locate the referred study.

##### Findings

This section provides a detailed description of the findings on the imaging examination. The findings should be described in a clear and concise manner, using standardized anatomic, pathologic, and radiologic terminology whenever possible.

When there are significant numbers of findings, the imaging clinician will typically organize them into groups, typically by anatomy. Reporting templates for particular procedure types (such as those at [radreport.org](https://radreport.org/)) will also often organize the findings.

An important distinction between Findings and Impressions is that Findings capture what the imaging clinician saw in the image, while Impressions capture what they inferred/concluded. The findings might record a radiolucency, while the impression records a fracture. There are some cases where the two overlap, but generally imaging clinicians try to capture in the Findings what the significant image features are and strive in the Impressions to communicate to the referring physician what they think those represent in clinical terms. In cases of disease-like imaging appearances (e.g. *5 mm non-obstructing left renal calculus*) that are observed in the images, they should be encoded as [[[ObservationFindingEuImaging]]] as well, not as Condition resources.

In this specification, findings are represented as resources following the [[[ObservationFindingEuImaging]]] profile. Optionally, this section can also hold one or more key image resources represented by either [[[ImagingSelectionKeyImageEuImaging]]] or {% if isR4 %}{{ MediaKeyImageEuImaging }}{% else %}{{ DocumentReferenceKeyImageEuImaging }}{% endif %} or other relevant images represented by a {% if isR4 %}[[[Media]]] or [[[DocumentReference]]]{% else %}[[[DocumentReference]]]{% endif %}.

##### Impression

Sometimes also called Conclusion or Diagnosis, provides the radiologist’s overall interpretation of the findings, a specific diagnosis and/or differential diagnosis (when possible), responses to any clinical questions posed by the referring physician, and any recommendations for further management and/or confirmation, as appropriate.

Recommendations most often cover subsequent diagnostic imaging or other diagnostic procedures such as biopsies or lab tests. They may also include suggestions to correlate the imaging result with other clinical information to improve the confidence of the diagnosis, referrals to specialists, or less commonly, therapeutic procedures. The recommendations may cite specific guidelines applied, particularly when the referring physician might be less familiar with the current guidelines for certain findings than the imaging clinician. The imaging clinician may take into account the expertise of the referring physician when composing recommendations; for an unusual cancer, a family physician might find follow-up recommendations more helpful than an oncology specialist would.

Since referring physicians may specifically focus their attention on this section, the imaging clinician may choose particularly important details such as key findings or any adverse events, to re-iterate and summarize here.

The order of items in the impression is often significant, in that imaging clinicians frequently put the most critical, most actionable, most significant items first in the impression section to minimize the chance of them being overlooked. In the case of differential diagnosis, the multiple possible diagnoses are typically presented in order from the most likely to the least likely. Impression items may also be numbered to facilitate verbal referencing or linking to communications.

Some items in the impression may be clinically significant but were not associated with the indications or reason for exam; for example, a lung nodule deemed to be suspicious on a chest exam for trauma. These are often referred to as “incidental findings”.

Some items in the impression may be critical, in that they represent the potential for severe negative clinical impact to the patient if appropriate action is not taken promptly. The presence of such items almost always results in a communication with care staff and/or the patient.

In this specification, impressions are represented by [[[ObservationFindingEuImaging]]] and [[[Condition]]] resources. The latter can be used when the imaging clinician asserts a diagnosis.

##### Recommendation

Some items in the impression may be considered actionable, in that some follow-up action or communication is advisable. The recommendations may or may not include a specific corresponding follow-up action. A corresponding communication to relevant persons may or may not have taken place during the reporting process and be noted in the report. In this specification, recommendations are represented as orders ([[[ServiceRequest]]] resources) or [[[CarePlan]]]s.

##### Communication

This is an optional section as it is not anticipated that it is often required.

There is strong interest in tooling to facilitate communicating critical results clearly and rapidly with the appropriate people, confirming that follow-up of actionable findings takes place, and making sure that incidental findings do not “fall through the cracks”.

Communications are records in the report about attempted and/or successful communications of some content of the report to the referring physician, the patient, or other appropriate person. These communications are initiated during the generation of the DiagnosticReport by members of the organization fulfilling that order. E.g. direct communication of time critical results by the radiologist to the referring physician.

Communication is not listed as a separate section in the ACR guidance, but codes for a communication section do exist. It is common practice to present communication records at the bottom of the report, just below the impressions, since they are often driven by specific items in the impression and occur at the end of the report creation process. Such communication records support medico-legal usage and the review and improvement of conformance to best practices for patient safety and quality of care.

The communication entry typically records the date, time, and method of communication, the person/organization contacted, and may summarize the content communicated.

Typically a [[[Communication]]] resource is used to represent such an event.

##### Report

When the report is represented as one complete narrative rather than separate document sections, `Composition.section[report]` carries the full report content.

### Representing unstructured (narrative) text in the report

The unstructured (narrative) text present in most imaging reports SHALL be encoded in each `Composition.section[].text` of the [`CompositionEuImaging`](StructureDefinition-CompositionEuImaging.html) profile,  if sections are present in the report, or in `Composition.section[report].text` if no sections are present.

The source data of that text SHALL be represented in an [`ObservationNarrativeReport`](StructureDefinition-ObservationNarrativeReport.html) profile, using its `valueString` or `valueAttachment` (in R4 a cross-version extension enables this type) element. That resource SHALL be referenced from [`DiagnosticReportEuImaging.result`](StructureDefinition-DiagnosticReportEuImaging-definitions.html#DiagnosticReport.result).

<figure>
 {% include narrative-report-diagram.svg %}
 <figcaption><b>Figure: Unstructured Narrative Representation in Imaging Report</b></figcaption>
 <p></p>
</figure>

<!-- Note: Although not mandated, creators MAY link the text in `Composition.section[].text` to the corresponding `ObservationNarrativeReport` that is present in the Bundle using the standard (textLink extension)[https://hl7.org/fhir/extensions/StructureDefinition-textLink.html]. -->
Note: When using `ObservationNarrativeReport.valueString`, two extensions are available to encode [xhtml](https://hl7.org/fhir/R4/extension-rendering-xhtml.html) or [markdown](https://hl7.org/fhir/R4/extension-rendering-markdown.html) content.

For more information on the rationale for this design, please read [Design Considerations: Narrative Content](design-considerations.html#narrative-unstructured-report-content-encoding).

### Report Versions

Documents are created, amended and updated during their lifecycle. So although the focus is on providing the most recent version of the imaging report, users should be prepared for receiving multiple versions of the same document.

Document versioning is tracked using different concepts:

* Bundle.identifier: a unique identifier of the Bundle
* issue/last-edit date: the date the document is issued/last changed.
* version: the version number of the document.
* related document: optional references to the version of the document this one replaces.

These fields are present on the key resources of this IG as is illustrated by the table below:

| Concept | DiagnosticReportEuImaging | CompositionEuImaging | BundleReportEuImaging |
| ------- | ------------------------- | -------------------- | --------------------- |
| clinically effective time (when study took place) | effective[x] | {%if isR4%}event.period{%else%}period{%endif%} | - |
| report content last logically changed by the author | - | date | - |
| report version issued/released to providers | issued | - | - |
| document created/assembled | - | - | timestamp |
| version | extension[artifactVersion] | {%if isR4%}extension[version]{%else%}version{%endif%} | - |
| related | - | relatesTo | - |


Imaging Report Producers SHOULD include version information in the documents, Consumers SHOULD take versioning into account.

#### Imaging report succession management

This IG adopts the HL7 [FHIR Clinical Document — Succession Management](https://hl7.org/fhir/uv/fhir-clinical-document/en/versioning.html) rules for Imaging Reports, restricted to replacement and retraction. The addendum scenario described in the mentioned specification is not allowed for EHDS Imaging Reports.

**Allowed scenarios:**

* **Replacement** — the previously reported content is changed. A *complete* new document (the full report, not only the changes) supersedes the previous one, which is not meant to be read anymore except for audit purposes.
In this case the new report references the previous one through `Composition.relatesTo` with {%if isR4%}`code = replaces` and the prior `Bundle.identifier` in `targetIdentifier`{%endif%}{%if isR5%}`type = replaces` and the prior `Bundle.identifier` in `resourceReference.identifier`{%endif%}. `DiagnosticReport.status` and `Composition.status` SHALL be aligned for both the new and previous reports as shown below.
* **Retraction** — the report was issued in error and is withdrawn, for example because it was assigned to the wrong patient or study. Following the FHIR Clinical Documents IG, the original report is replaced by an empty `Composition` and empty `DiagnosticReport` (no clinical content, preserving/updating the references, and a minimal explanatory narrative) with the value of `Composition.status` and `DiagnosticReport.status` set to `entered-in-error`.

Note: The `DiagnosticReport.status` version management model is specific to this specification and is not part of the FHIR Clinical Documents IG.

**Succession status mapping**

| Use case | New Composition.relatesTo.{%if isR4%}code{%else%}type{%endif%} | New Composition.status | New DiagnosticReport.status | Previous Composition.relatesTo | Previous Composition.status | Previous DiagnosticReport.status |
| -------------------- | -------------------------- | ---------------------- | --------------------------- | ------------------------------ | --------------------------- | -------------------------------- |
| Replacement | `replaces` | `final` | `amended` | – | `final` | `final` |
| Retraction | `replaces` | `entered-in-error` | `entered-in-error` | – | `final` | `final` |

See [Support for report replacement and retraction](patterns-and-guidelines.html#support-for-report-replacement-and-retraction) for implementation guidance and worked examples.
