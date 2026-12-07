These two synthetic CDA R2 documents illustrate how imaging-report content can be represented as FHIR document Bundles using the current HL7 Europe Imaging profiles. They are illustrative mappings, not a normative CDA-to-FHIR transformation or a CDA/IHE conformance claim. The CDA downloads and derived examples are licensed under CC0-1.0.

The FHIR examples preserve the source report text and clinically meaningful metadata where the current profiles provide a suitable representation. `ClinicalDocument.id` is used as the report identifier in the Bundle, Composition and DiagnosticReport. The CDA `versionNumber` is represented using the existing cross-version Composition version pattern. The source `setId`, author timestamp, and confidentiality code do not have a directly equivalent shared profile element here; they remain visible in the downloadable CDA and are not represented as invented extensions.

The CDA contains an accession number and narrative indication, but no separate order identifier or order resource. Each FHIR Bundle therefore includes a minimal ServiceRequest as a modeling aid for the Imaging Report order linkage; its reason carries the source indication, and its identifier carries the accession. The indication is also displayed in the Composition Order section. It is not coded because the CDA supplies no indication code. The same source text remains in an `ObservationNarrativeReport` referenced from `DiagnosticReport.result`, consistent with [FHIR-56725](https://jira.hl7.org/browse/FHIR-56725). This is not a claim that the CDA contained a separate order resource.

### Key CDA-to-FHIR mappings

| CDA content | FHIR representation | Mapping notes |
|---|---|---|
| `ClinicalDocument.id` | `Bundle.identifier`, `Composition.identifier`, `DiagnosticReport.identifier` | Preserves the report document identifier. |
| `ClinicalDocument.code`, `title` | `Composition.type`, `Composition.title`, `DiagnosticReport.code` | Preserves the report type and document title. |
| `ClinicalDocument.effectiveTime` | `Composition.date`, `DiagnosticReport.issued` | Represents the report document time, not the separate author timestamp or study acquisition time. |
| `ClinicalDocument.versionNumber` | `Composition.version` | R5 uses the native element; R4 uses the existing cross-version version extension. |
| Patient, author, legal authenticator, reporting organization, custodian | `Patient`, `Practitioner`/`PractitionerRole`, `Organization`, `Composition`, `DiagnosticReport` | Author and authenticator are represented as PractitionerRoles; reporting organization and custodian remain distinct. |
| Accession number and indication | `ServiceRequestOrderEuImaging.identifier[accessionNumber]` and `.reason`; Composition Order section | R4 represents the reason through the ServiceRequest reason cross-version extension; R5 uses `reason.concept`. The source indication is narrative, so no code is inferred. |
| `documentationOf/serviceEvent` code and time | `ProcedureEuImaging` | Represents the performed imaging service event, distinct from the report type. |
| Study Instance UID | `ImagingStudyEuImaging.identifier[studyInstanceUid]` | Identifies the imaging study, not the report or order. |
| Findings, technique, impression and other source narrative | `Composition.section[].text` plus `ObservationNarrativeReport` referenced from `DiagnosticReport.result` | The Composition sections provide document rendering; narrative Observations preserve source text. Structured findings remain separate. |
| Coded appendicitis finding in report 002 | `ObservationFindingEuImaging` | Preserves the source-coded finding without deriving additional structured findings from prose. |
| `ClinicalDocument.setId`, author timestamp, confidentiality code | No shared target in these examples | Retained in the downloadable CDA; no profile extensions are invented. The Composition date and DiagnosticReport issued time represent the CDA document effective time, not the distinct author timestamp. |

#### 001 Simple single-study report

[Download original CDA](cda-001-simple-single-study.xml) · [FHIR document Bundle](Bundle-CdaBundle001.html)

<figure class="diagram">
  {% include cda-bundle-001.svg %}
  <figcaption>Report content in document Bundle CdaBundle001. Arrows show references; the DiagnosticReport-to-Composition element differs between R4 and R5.</figcaption>
</figure>

<figure class="diagram">
  {% include cda-bundle-001-context.svg %}
  <figcaption>Clinical context and participants in CdaBundle001. Subject arrows are omitted for clarity: the Composition, DiagnosticReport, ServiceRequest, ImagingStudy, Procedure and all Observations refer to CdaPatient001.</figcaption>
</figure>

This chest radiograph has a narrative indication, finding, and impression. The indication is carried by the ServiceRequest reason and shown in the Composition Order section. Each source narrative is retained in an `ObservationNarrativeReport` referenced from `DiagnosticReport.result`; no coded finding is inferred from the prose.

- **Indication:** Cough and fever for three days. Exclude pneumonia.
- **Procedure:** Chest X-ray, 2026-12-04 14:00–14:05 +0100.
- **Findings:** Heart size is normal. No focal air-space opacity, pleural effusion, or pneumothorax.
- **Impression:** No acute cardiopulmonary abnormality.

#### 002 Structured radiology report

[Download original CDA](cda-002-structured-radiology-report.xml) · [FHIR document Bundle](Bundle-CdaBundle002.html)

<figure class="diagram">
  {% include cda-bundle-002.svg %}
  <figcaption>Report content in document Bundle CdaBundle002. Arrows show references; the DiagnosticReport-to-Composition element differs between R4 and R5.</figcaption>
</figure>

<figure class="diagram">
  {% include cda-bundle-002-context.svg %}
  <figcaption>Clinical context and participants in CdaBundle002. Subject arrows are omitted for clarity: the Composition, DiagnosticReport, ServiceRequest, ImagingStudy, Procedure and all Observations refer to CdaPatient002. CdaAppendicitisFinding002 also refers to CdaServiceRequest002 via basedOn.</figcaption>
</figure>

This CT report has indication, technique, narrative findings, one coded finding and an impression. The indication is carried by the ServiceRequest reason and shown in the Composition Order section. The FHIR Bundle preserves the source narratives in `ObservationNarrativeReport` resources referenced from `DiagnosticReport.result`, and represents the coded appendicitis finding as an `ObservationFindingEuImaging`.

- **Indication:** Right lower-quadrant pain and raised inflammatory markers.
- **Technique:** Portal venous phase CT after intravenous contrast. Coronal and sagittal reformats reviewed.
- **Findings:** Liver: no focal lesion. Appendix: dilated to 10 mm with periappendiceal fat stranding. No abscess or free intraperitoneal gas.
- **Structured finding:** LOINC `LA19709-7` (Abnormal), with SNOMED CT `74400008` (Appendicitis).
- **Impression:** Acute uncomplicated appendicitis.

The CDA author and legal authenticator are represented by a Practitioner/PractitionerRole; the reporting organization and document custodian remain separate. The ServiceRequest reason, Composition Order section and indication Observation preserve the same source indication. Findings, technique and impression text appears in Composition narrative sections and in `ObservationNarrativeReport` resources linked from the DiagnosticReport. The structured performed procedure remains a `ProcedureEuImaging` entry. Findings are linked from both the Composition and DiagnosticReport. A history section absent from the source is marked unavailable rather than inferred.
