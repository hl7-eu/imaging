{% include variable-definitions.md %}
For report creators, this page provides guidance on how to populate the narrative of each section, which is encoded in the `Composition.section.text` element of each section slice of this profile.

The table below suggests the data points that SHOULD be included, and the source of those data. Those data points can be in a first order resource, referenced directly from the Composition (e.g. ImOrder), or they can live in a second,third order resource (e.g. Medication). For the later, a second query or a FHIR path (resolve) expression is required to fetch them.

NOTE: Structural concerns and rationale on the ImComposition profile can be found in the [CompositionEuImaging](StructureDefinition-CompositionEuImaging.html), which is the parent type of this Report-ImComposition profile.

## Elements to include in sections narratives

### Header

The following table lists the elements that should be included in the narrative of the Header section.

{:.grid}
| First order resource | Element | Referenced resource | Logical model resource.field |
| -------- | ------- | -------------- | --------------------- |
| CompositionEuImaging | subject | EuPatient | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.subject |
| DiagnosticReportEuImaging | subject | EuPatient | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.subject |
| CompositionEuImaging | identifier |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.identifier |
| DiagnosticReportEuImaging | identifier |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.identifier |
| CompositionEuImaging | author[author] | EuDevice | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.author[x] |
| DiagnosticReportEuImaging | resultsInterpreter[author] | EuOrganization | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.author[x] |
| DiagnosticReportEuImaging | performer[organization] | EuOrganization | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.author[x] |
| DiagnosticReportEuImaging | resultsInterpreter[author] | EuPractitionerRole | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.author[x] |
| CompositionEuImaging | date |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.date |
| DiagnosticReportEuImaging | issued |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.date |
| CompositionEuImaging | status |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.status |
| DiagnosticReportEuImaging | status |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.status |
| CompositionEuImaging | language |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.language |
| DiagnosticReportEuImaging | language |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.language |
| CompositionEuImaging | category[imaging-report] |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.documentType |
| DiagnosticReportEuImaging | category[imaging-report] |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.documentType |
| CompositionEuImaging | title |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.documentTitle |
| CompositionEuImaging | event.period |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.period |
| DiagnosticReportEuImaging | effectivePeriod |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.period |
| CompositionEuImaging | version |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.version |
| DiagnosticReportEuImaging | extension[artifactVersion] |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.version |
| CompositionEuImaging | attester[resultValidator] |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.attestation |
| CompositionEuImaging | attester[resultValidator].party | EuPractitionerRole | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.attestation.attester[x] |
| CompositionEuImaging | attester[resultValidator].party.extension[deviceAttester] |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.attestation.attester[x] |
| CompositionEuImaging | attester[resultValidator].time |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.attestation.datetime |
| CompositionEuImaging | attester[legalAuthenticator] |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.legalAuthentication |
| CompositionEuImaging | attester[legalAuthenticator].time |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.legalAuthentication.datetime |
| CompositionEuImaging | category[diagnostic-service] | ImagingStudyEuImaging | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.eventType |
| ProcedureEuImaging | code | EuLocation | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.eventType |
| ImagingStudyEuImaging | series.modality |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.eventType |
| ImagingStudyEuImaging | modality |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.eventType |
| DiagnosticReportEuImaging | category[diagnostic-service] |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.serviceSpecialty |
| CompositionEuImaging | category[diagnostic-service] |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.serviceSpecialty |
| CompositionEuImaging | custodian | EuOrganization | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.custodian |
| CompositionEuImaging | extension[informationRecipient] |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.intendedRecipient[x] |
| DiagnosticReportEuImaging | extension[informationRecipient] |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.intendedRecipient[x] |

### Imaging Study — LOINC [18726-0 | Radiology studies (set) |](https://loinc.org/18726-0)

The following table lists the elements that should be included in the narrative of the Imaging Study section.

{:.grid}
| First order resource | Element | Referenced resource | Logical model resource.field |
| -------- | ------- | -------------- | --------------------- |
| EuDevice | type |  | [EHDSDevice](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSDevice.html).type |
| ImagingStudyEuImaging | series.specimen | EuSpecimen | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.specimen |
| ImagingStudyEuImaging | series.modality |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.examinationReport.modality |
| ImagingStudyEuImaging | series.bodySite |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.examinationReport.bodySite |
| ImagingStudyEuImaging | status |  | [EHDSImagingStudy](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingStudy.html).header.status |
| ImagingStudyEuImaging | series.modality |  | [EHDSImagingStudy](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingStudy.html).modality |
| ImagingStudyEuImaging | started |  | [EHDSImagingStudy](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingStudy.html).started |
| ImagingStudyEuImaging | description |  | [EHDSImagingStudy](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingStudy.html).description |

### Order — LOINC [55115-0 | Requested imaging studies information Document |](https://loinc.org/55115-0)

The following table lists the elements that should be included in the narrative of the Order section.

{:.grid}
| First order resource | Element | Referenced resource | Logical model resource.field | Comments |
| -------- | ------- | -------------- | --------------------- | -------- |
| ServiceRequestOrderEuImaging | identifier[accessionNumber] |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.accessionNumber |  |
| CompositionEuImaging | extension[informationRecipient] |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).header.intendedRecipient[x] |  |
| ServiceRequestOrderEuImaging | authoredOn |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.orderInformation.orderDateAndTime |  |
| ServiceRequestOrderEuImaging | requester |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.orderInformation.orderPlacer[x] |  |
| ServiceRequestOrderEuImaging | reason.concept |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.orderInformation.orderReason[x] |  |
| ServiceRequestOrderEuImaging | reason.concept |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.orderInformation.clinicalQuestion | Order reason and clinical question map to the same element by design choice |
| ServiceRequestOrderEuImaging | code |  | . |  |

### History — LOINC [11329-0 | History general Narrative - Reported |](https://loinc.org/11329-0)

The following table lists the elements that should be included in the narrative of the History section.

{:.grid}
| First order resource | Element | Referenced resource | Logical model resource.field |
| -------- | ------- | -------------- | --------------------- |
| CompositionEuImaging | section[history].entry |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.supportingInformation.observation |
| DiagnosticReportEuImaging | extension[patientHistory] |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.supportingInformation.observation |
| CompositionEuImaging | section[history].entry |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.supportingInformation.condition |
| DiagnosticReportEuImaging | extension[patientHistory] |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.supportingInformation.condition |
| CompositionEuImaging | section[history].entry |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.supportingInformation.priorMedicationAdministration |
| DiagnosticReportEuImaging | extension[patientHistory] |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.supportingInformation.priorMedicationAdministration |
| CompositionEuImaging | section[history].entry |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.supportingInformation.device |
| DiagnosticReportEuImaging | extension[patientHistory] |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.supportingInformation.device |
| CompositionEuImaging | section[history].entry |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.supportingInformation.pregnancyStatus |
| DiagnosticReportEuImaging | extension[patientHistory] |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.supportingInformation.pregnancyStatus |
| EuPatient | extension[sex-for-clinical-use] |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.supportingInformation.sexForClinicalUse |

### Procedure — LOINC [55111-9 | Current imaging procedure descriptions Document |](https://loinc.org/55111-9)

The following table lists the elements that should be included in the narrative of the Procedure section.

{:.grid}
| First order resource | Element | Referenced resource | Logical model resource.field | Comments |
| -------- | ------- | -------------- | --------------------- | -------- |
| EuAllergyIntolerance | criticality |  | [EHDSAllergyIntolerance](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSAllergyIntolerance.html).criticality |  |
| EuAllergyIntolerance | onsetPeriod |  | [EHDSAllergyIntolerance](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSAllergyIntolerance.html).onsetDate |  |
| EuAllergyIntolerance | onsetDateTime |  | [EHDSAllergyIntolerance](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSAllergyIntolerance.html).onsetDate |  |
| EuAllergyIntolerance | reaction |  | [EHDSAllergyIntolerance](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSAllergyIntolerance.html).reaction |  |
| EuAllergyIntolerance | reaction.manifestation |  | [EHDSAllergyIntolerance](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSAllergyIntolerance.html).reaction.manifestation |  |
| EuAllergyIntolerance | reaction.severity |  | [EHDSAllergyIntolerance](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSAllergyIntolerance.html).reaction.severity |  |
| EuDevice | type |  | [EHDSDevice](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSDevice.html).type |  |
| DiagnosticReportEuImaging | extension[procedure] |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.exposureInformation | Comments in this issue https://github.com/Xt-EHR/xt-ehr-common/issues/365 |
| CompositionEuImaging | section[procedure].entry[procedure] | EuProcedure | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.examinationReport.imagingProcedures |  |
| CompositionEuImaging | section[procedure].entry[adverse-event] |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.examinationReport.adverseReaction |  |
| EuMedicationAdministration | reason |  | [EHDSMedicationAdministration](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSMedicationAdministration.html).reason[x] |  |
| EuMedicationAdministration | note |  | [EHDSMedicationAdministration](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSMedicationAdministration.html).note |  |

### Comparison — LOINC [18834-2 | Radiology Comparison study (narrative) |](https://loinc.org/18834-2)

The following table lists the elements that should be included in the narrative of the Comparison section.

{:.grid}
| First order resource | Element | Referenced resource | Logical model resource.field |
| -------- | ------- | -------------- | --------------------- |
| CompositionEuImaging | section[comparison].entry[comparedstudy] | ImagingStudyEuImaging | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.comparisonStudy |

### Findings — LOINC [59776-5 | Procedure findings Narrative |](https://loinc.org/59776-5)

The following table lists the elements that should be included in the narrative of the Findings section.

{:.grid}
| First order resource | Element | Referenced resource | Logical model resource.field |
| -------- | ------- | -------------- | --------------------- |
| ObservationNarrativeReport | value[x] |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.examinationReport.results[x] |
| CompositionEuImaging | section[report].entry[narrative-report] |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.examinationReport.results[x] |
| CompositionEuImaging | section[findings].entry[finding] |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.examinationReport.results[x] |
| DiagnosticReportEuImaging | result |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.examinationReport.results[x] |

### Impression — LOINC [19005-8 | Radiology Imaging study \[Impression\] (narrative) |](https://loinc.org/19005-8)

The following table lists the elements that should be included in the narrative of the Impression section.

{:.grid}
| First order resource | Element | Referenced resource | Logical model resource.field |
| -------- | ------- | -------------- | --------------------- |
| EuCondition | code |  | [EHDSCondition](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSCondition.html).problem |
| EuCondition | severity |  | [EHDSCondition](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSCondition.html).severity |
| CompositionEuImaging | section[impression].text |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.examinationReport.conclusion.impression |
| CompositionEuImaging | section[impression].entry[impressions] | Condition | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.examinationReport.conclusion.conditionOrFinding[x] |
| CompositionEuImaging | section[impression].entry[impressions] | ObservationFindingEuImaging | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.examinationReport.conclusion.conditionOrFinding[x] |

### Recommendation — LOINC [18783-1 | Radiology Study recommendation (narrative) |](https://loinc.org/18783-1)

The following table lists the elements that should be included in the narrative of the Recommendation section.

{:.grid}
| First order resource | Element | Referenced resource | Logical model resource.field |
| -------- | ------- | -------------- | --------------------- |
| EuCarePlan | status |  | [EHDSCarePlan](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSCarePlan.html).header.status |
| EuCarePlan | title |  | [EHDSCarePlan](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSCarePlan.html).title |
| EuCarePlan | description |  | [EHDSCarePlan](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSCarePlan.html).description |
| EuCarePlan | activity |  | [EHDSCarePlan](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSCarePlan.html).activity[x] |
| EuCarePlan | description |  | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.recommendation.description |
| CompositionEuImaging | section[recommendation].entry[suggestion] | EuCarePlan | [EHDSImagingReport](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-EHDSImagingReport.html).body.recommendation.carePlan |

### R5 Composition section

The following table lists the elements that should be included in the narrative of the R5 Composition section section.

{:.grid}
| First order resource | Element | Referenced resource | Logical model resource.field | Comments |
| -------- | ------- | -------------- | --------------------- | -------- |
| R5 Mapped Resource | R5 Mapped Field |  | [Xt-EHR resource](https://www.xt-ehr.eu/fhir/models/1.0.0/StructureDefinition-Xt-EHR resource.html).Xt-EHR field | R5 Comments |
