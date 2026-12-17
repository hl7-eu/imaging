{% include variable-definitions.md %}
### Related specifications

This page describes how this specification relates to other relevant imaging specifications, including the IHE Imaging Diagnostic Report ({{iheIDR}}), the Imaging Manifest ({{iheMADO}}), and the {{EuridiceHealthDataAPI}}.

#### EU Health Access API for Imaging Reports (R4)

This specification is designed to be compatible with the {{EuridiceHealthDataAPI}}, which defines generic document- and resource-level access actors and capability statements for exchanging health data in the European context.

The {{imagingApiR4}} guide specifies FHIR R4 document-based and resource-based access for imaging reports through the European Health Access API. It builds on actors and exchange patterns defined by {{EuridiceHealthDataAPI}}. This Imaging Report guide defines the report content and clinical resources; the API guide defines how those reports are exposed and accessed.

#### IHE Imaging Diagnostic Report ({{iheIDR}})

The {{iheIDR}} is a technical framework developed by the IHE Radiology Technical Committee. It aims to standardize the reporting of imaging studies and is based on the FHIR (HL7® FHIR® Standard) model, targeting the upcoming FHIR R6 release. The main target of this specification is to ease the inclusion of structured data and allow for reuse of structured data from previous reports.

The intent of this specification is to align with {{iheIDR}} so that an instance that conforms to this specification also conforms to the {{iheIDR}} specification. But as both specifications are still under development, slight non-conformities are inevitable. In order to mitigate these, the team working on the HL7eu Imaging Report is in regular contact with IHE-RAD to resolve any incompatibilities.

This guide adopts the suggested Composition section division from IHE-IDR. A consistent structure helps healthcare professionals locate report information and avoids tying the Composition structure to a rendered form that may be difficult for importing systems to represent.

#### Imaging Manifest ({{iheMADO}})
 
The European imaging specifications consist of the imaging manifest and the imaging report. The report represents the report as written by the clinician. The manifest ({{iheMADO}}) provides a summary of the data available in the DICOM study. It is represented as a FHIR Bundle simultaneously to the imaging report. This allows it to be distributed in the same ({{iheMHD}}) infrastructure as is defined by {{euridiceAPI}}.

The separation between report and manifest is intentional: the report communicates the clinician-authored interpretation and supporting clinical content, while the manifest communicates imaging-study inventory and retrieval context for DICOM access. Keeping them separate preserves clinical traceability and avoids coupling report content to potentially changing image-location endpoints. Report workflows (RIS/EHR-centric) and image-storage workflows (PACS-centric) have historically evolved in different technical stacks, so the two artifacts remain distinct while linked and usable together.

Structured imaging reports are accessed through their `DiagnosticReport`; the `Composition` provides the document representation and is linked from the `DiagnosticReport` through its native `composition` element in R5 or the `DiagnosticReportCompositionR5` extension in R4. The `DiagnosticReport` also references an `ImagingStudy` when study information is known. These resources are entrypoints for report and study information, while the manifest separately describes available DICOM study data and its retrieval endpoints.

{% if isR5 %}
```mermaid
classDiagram
 class ImagingStudyEuImaging{
 <<ImagingStudy>>
 identifier: studyInstanceUid
 }
 class DiagnosticReportEuImaging{
 <<DiagnosticReport>>
 identifier
 }
 class CompositionEuImaging{ <<Composition>>}

 DiagnosticReportEuImaging --> ImagingStudyEuImaging: study
 DiagnosticReportEuImaging --> CompositionEuImaging: composition
 CompositionEuImaging --> DiagnosticReportEuImaging: extension[diagnosticReport-reference]

 note for DiagnosticReportEuImaging "entry point for structured report"
 note for ImagingStudyEuImaging "entry point for study"
```
{% endif %}

{% if isR4 %}
```mermaid
classDiagram
 class ImagingStudyEuImaging{
 <<ImagingStudy>>
 identifier: studyInstanceUid
 }
 class DiagnosticReportEuImaging{
 <<DiagnosticReport>>
 identifier
 }
 class CompositionEuImaging{ <<Composition>>}

 DiagnosticReportEuImaging --> ImagingStudyEuImaging: imagingStudy
 DiagnosticReportEuImaging --> CompositionEuImaging: extension[DiagnosticReportCompositionR5]
 CompositionEuImaging --> DiagnosticReportEuImaging: extension[diagnosticReport-reference]

 note for DiagnosticReportEuImaging "entry point for structured report"
 note for ImagingStudyEuImaging "entry point for study"
```
{% endif %}

Any Composition-to-DiagnosticReport reference shown above is optional and discouraged.

The report and manifest have distinct roles: the clinical report is typically held in the RIS or EHR, while the manifest represents study information held in the PACS. Keep changing image-location endpoints in the manifest rather than the report so storage-location updates do not make a signed report stale. Stable identifiers support traceability and bidirectional lookup between the report and manifest.

The sequence diagram presented below presents a typical use case in which both specifications are used. It corresponds to the report-driven retrieval use case published in {{iheMADO}} Volume 1.

<figure>
  {% include mado-volume1-eu2-report-driven-retrieval.svg %}
  <figcaption>Figure 1: Use case describing report and manifest use</figcaption>
</figure>
<br clear="all"/>

The Clinician searches for imaging reports, selects the report to inspect and retrieves it.

After reviewing the report and determining that image access is needed, the Clinician searches for the study manifest related to the report, retrieves it and determines which images/series to view.

Using the {{iheXcWado}} URL provided by the manifest, the Clinician downloads the relevant DICOM images and renders them.

#### Bidirectional lookup between report and manifest

The same linkage model supports both directions:
* **Report to manifest**: start from an imaging report and query for the associated manifest.
* **Manifest to report**: start from a manifest and query for the associated report(s).

The primary anchors for this linkage are:
* **StudyInstanceUID** (study-level relation);
* **accession-number** (order/request-level relation).

Matching solely on **StudyInstanceUID** is often not feasible, as RIS and PACS systems do not always share the same Study Instance UID (for example, when the RIS was not the Modality Worklist Provider). Implementers should therefore support matching on **accession-number**, recognising that an accession number may not be globally unique. It is **recommended** to carry both identifiers, and to combine **accession-number** with **patient identifiers** when resolving manifests. The report-driven retrieval flow above accordingly supports retrieval of imaging study manifests using accession number and patient identifiers.
