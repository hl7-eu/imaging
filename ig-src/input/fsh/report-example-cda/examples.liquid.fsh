RuleSet: CdaReportCategories
* category[diagnostic-service] = http://terminology.hl7.org/CodeSystem/v2-0074#RAD
* category[imaging-report] = $loinc#85430-7 "Diagnostic imaging report"
* category[imaging] = http://hl7.eu/fhir/{% if isR5 %}eu-{% endif %}health-data-api/CodeSystem/eehrxf-document-priority-category-cs#Medical-Imaging

RuleSet: CdaReportIdentifier(reportid)
* identifier.system = "urn:oid:2.16.528.1.1007.3.1"
* identifier.value = "{reportid}"

RuleSet: CdaAccessionReference(order, accession)
* basedOn[ServiceRequestOrderEuImagingaccession] = Reference({order})
* basedOn[ServiceRequestOrderEuImagingaccession].identifier
  * type.coding[v2-0203-coding] = $v2-0203#ACSN
  * system = "urn:oid:2.16.528.1.1007.3.6"
  * value = "{accession}"

Instance: CdaReportingOrganization
InstanceOf: $EuOrganization
Title: "Organization: CDA report producer"
Description: "Synthetic radiology organization named as the authoring and reporting organization in both source CDA reports."
Usage: #inline
* identifier.system = "urn:oid:2.16.528.1.1007.3.5"
* identifier.value = "SYNTH-RAD-DEPT"
* name = "Example University Hospital Radiology"

Instance: CdaCustodianOrganization
InstanceOf: $EuOrganization
Title: "Organization: CDA report custodian"
Description: "Synthetic custodian organization from both source CDA reports; kept distinct from the reporting organization."
Usage: #inline
* identifier.system = "urn:oid:2.16.528.1.1007.3.5"
* identifier.value = "SYNTH-HOSPITAL"
* name = "Example University Hospital"

Instance: CdaPractitioner001
InstanceOf: $EuPractitioner
Title: "Practitioner: CDA report author 001"
Description: "Synthetic author and legal authenticator of source CDA report 001."
Usage: #inline
* identifier.system = "urn:oid:2.16.528.1.1007.3.4"
* identifier.value = "RAD-001"
* name.prefix = "Dr"
* name.given = "Robin"
* name.family = "Radiologist"

Instance: CdaPractitionerRole001
InstanceOf: $EuPractitionerRole
Title: "PractitionerRole: CDA report author 001"
Description: "Synthetic report-author role linking the source author to the reporting organization."
Usage: #inline
* practitioner = Reference(CdaPractitioner001)
* organization = Reference(CdaReportingOrganization)

Instance: CdaPractitioner002
InstanceOf: $EuPractitioner
Title: "Practitioner: CDA report author 002"
Description: "Synthetic author and legal authenticator of source CDA report 002."
Usage: #inline
* identifier.system = "urn:oid:2.16.528.1.1007.3.4"
* identifier.value = "RAD-002"
* name.prefix = "Dr"
* name.given = "Taylor"
* name.family = "Reporter"

Instance: CdaPractitionerRole002
InstanceOf: $EuPractitionerRole
Title: "PractitionerRole: CDA report author 002"
Description: "Synthetic report-author role linking the source author to the reporting organization."
Usage: #inline
* practitioner = Reference(CdaPractitioner002)
* organization = Reference(CdaReportingOrganization)

Instance: CdaPatient001
InstanceOf: $EuPatient
Title: "Patient: CDA report 001"
Description: "Synthetic patient described in CDA report 001."
Usage: #inline
* identifier.system = "urn:oid:2.16.528.1.1007.3.3"
* identifier.value = "SYNTH-PAT-001"
* name.given = "Alex"
* name.family = "Example"
* birthDate = "1980-01-01"
* gender = #other

Instance: CdaServiceRequest001
InstanceOf: ServiceRequestOrderEuImaging
Title: "ServiceRequest: CDA report 001 accession link"
Description: "Minimal profile-compatible order carrying the CDA accession and source indication; the CDA has no separate order identifier."
Usage: #inline
* status = #unknown
* intent = #order
* category[imaging] = $sct#363679005 "Imaging"
* subject = Reference(CdaPatient001)
* identifier[accessionNumber]
  * type.coding[v2-0203-coding] = $v2-0203#ACSN
  * system = "urn:oid:2.16.528.1.1007.3.6"
  * value = "ACC-IMAGING-0001"
{{R4}}* extension[reason].extension[concept].valueCodeableConcept.text = "Cough and fever for three days. Exclude pneumonia."
{{R5}}* reason.concept.text = "Cough and fever for three days. Exclude pneumonia."

Instance: CdaImagingStudy001
InstanceOf: ImagingStudyEuImaging
Title: "ImagingStudy: CDA report 001"
Description: "Synthetic imaging study identified by the Study Instance UID in CDA report 001."
Usage: #inline
* status = #unknown
* subject = Reference(CdaPatient001)
* started = "2026-12-04T14:00:00+01:00"
* identifier[studyInstanceUid]
  * type = http://dicom.nema.org/resources/ontology/DCM#110180 "Study Instance UID"
  * system = "urn:dicom:uid"
  * value = "urn:oid:1.2.840.113619.2.55.3.604688654.20261204.1"
* insert CdaAccessionReference(CdaServiceRequest001, ACC-IMAGING-0001)

Instance: CdaProcedure001
InstanceOf: ProcedureEuImaging
Title: "Procedure: CDA report 001 imaging acquisition"
Description: "Performed chest radiograph service event from CDA report 001."
Usage: #inline
* status = #completed
* code = $loinc#36643-5 "Chest X-ray"
* subject = Reference(CdaPatient001)
{{R4}}* performedPeriod.start = "2026-12-04T14:00:00+01:00"
{{R4}}* performedPeriod.end = "2026-12-04T14:05:00+01:00"
{{R5}}* occurrencePeriod.start = "2026-12-04T14:00:00+01:00"
{{R5}}* occurrencePeriod.end = "2026-12-04T14:05:00+01:00"

Instance: CdaNarrativeFinding001
InstanceOf: ObservationNarrativeReport
Title: "Observation: CDA report 001 findings"
Description: "Complete findings narrative from the CDA report 001 Findings section."
Usage: #inline
* status = #final
* subject = Reference(CdaPatient001)
* valueString = "Heart size is normal. No focal air-space opacity, pleural effusion, or pneumothorax."

Instance: CdaNarrativeIndication001
InstanceOf: ObservationNarrativeReport
Title: "Observation: CDA report 001 indication"
Description: "Source indication narrative from the CDA report 001 Indication section."
Usage: #inline
* status = #final
* subject = Reference(CdaPatient001)
* valueString = "Cough and fever for three days. Exclude pneumonia."

Instance: CdaNarrativeImpression001
InstanceOf: ObservationNarrativeReport
Title: "Observation: CDA report 001 impression"
Description: "Source impression narrative from the CDA report 001 Impression section."
Usage: #inline
* status = #final
* subject = Reference(CdaPatient001)
* valueString = "No acute cardiopulmonary abnormality."

Instance: CdaComposition001
InstanceOf: CompositionEuImaging
Title: "Composition: CDA report 001"
Description: "Document composition corresponding to the synthetic chest radiograph CDA."
Usage: #inline
* insert CdaReportIdentifier(RAD-REPORT-0001)
* status = #final
* type = $loinc#18748-4 "Diagnostic imaging study"
* insert CdaReportCategories
* subject = Reference(CdaPatient001)
* date = "2026-12-04T14:30:00+01:00"
* language = #en-GB
* title = "Chest radiograph report"
* author[author] = Reference(CdaPractitionerRole001)
* author[organization] = Reference(CdaReportingOrganization)
* custodian = Reference(CdaCustodianOrganization)
* attester[legalAuthenticator].time = "2026-12-04T14:30:00+01:00"
* attester[legalAuthenticator].party = Reference(CdaPractitionerRole001)
{{R4}}* extension[version].valueString = "1"
{{R5}}* version = "1"
// narrative:generated:begin text (composition-narrative-check v2)
* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p><b>Chest radiograph report</b></p><p>Report identifier: RAD-REPORT-0001.</p><p>Status: final.</p><p>Issued: 2026-12-04 14:30 +0100.</p><p>Patient: Alex Example, born 1980-01-01.</p><p>Author and legal authenticator: Dr Robin Radiologist, Example University Hospital Radiology.</p><p>Custodian: Example University Hospital.</p></div>"
// narrative:generated:end text
* section[imagingstudy]
  * title = "Imaging Study"
  * code = $loinc#18726-0 "Radiology studies (set)"
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Study Instance UID: 1.2.840.113619.2.55.3.604688654.20261204.1.</p></div>"
  * entry[imagingstudy] = Reference(CdaImagingStudy001)
* section[order]
  * title = "Order"
  * code = $loinc#55115-0 "Requested imaging studies information Document"
  // narrative:generated:begin section[order] (composition-narrative-check v2)
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Accession number: ACC-IMAGING-0001.</p><p>Indication: Cough and fever for three days. Exclude pneumonia.</p><p>No separate order identifier is present in the CDA source.</p></div>"
  // narrative:generated:end section[order]
  * entry[order] = Reference(CdaServiceRequest001)
* section[history]
  * title = "History"
  * code = $loinc#11329-0 "History general Narrative - Reported"
  * emptyReason = http://terminology.hl7.org/CodeSystem/list-empty-reason#unavailable "Unavailable"
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>No separate history section is present in the CDA source.</p></div>"
* section[procedure]
  * title = "Procedure"
  * code = $loinc#55111-9 "Current imaging procedure descriptions Document"
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Chest X-ray acquisition, 2026-12-04 14:00 to 14:05 +0100.</p></div>"
  * entry[procedure] = Reference(CdaProcedure001)
* section[findings]
  * title = "Findings"
  * code = $loinc#59776-5 "Findings"
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Heart size is normal. No focal air-space opacity, pleural effusion, or pneumothorax.</p></div>"
  * entry[finding] = Reference(CdaNarrativeFinding001)
* section[impression]
  * title = "Impression"
  * code = $loinc#19005-8 "Radiology Imaging study [Impression] (narrative)"
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>No acute cardiopulmonary abnormality.</p></div>"
Instance: CdaDiagnosticReport001
InstanceOf: DiagnosticReportEuImaging
Title: "DiagnosticReport: CDA report 001"
Description: "Computable imaging-report resource corresponding to the chest radiograph CDA."
Usage: #inline
* insert CdaReportIdentifier(RAD-REPORT-0001)
* status = #final
* code = $loinc#18748-4 "Diagnostic imaging study"
* insert CdaReportCategories
* subject = Reference(CdaPatient001)
* issued = "2026-12-04T14:30:00+01:00"
* performer[organization] = Reference(CdaReportingOrganization)
* resultsInterpreter[author] = Reference(CdaPractitionerRole001)
* insert CdaAccessionReference(CdaServiceRequest001, ACC-IMAGING-0001)
{{R4}}* imagingStudy = Reference(CdaImagingStudy001)
{{R5}}* study = Reference(CdaImagingStudy001)
{{R4}}* extension[DiagnosticReportCompositionR5].valueReference = Reference(CdaComposition001)
{{R5}}* composition = Reference(CdaComposition001)
* result[+] = Reference(CdaNarrativeFinding001)
* result[+] = Reference(CdaNarrativeIndication001)
* result[+] = Reference(CdaNarrativeImpression001)
* conclusion = "No acute cardiopulmonary abnormality."

Instance: CdaPatient002
InstanceOf: $EuPatient
Title: "Patient: CDA report 002"
Description: "Synthetic patient described in CDA report 002."
Usage: #inline
* identifier.system = "urn:oid:2.16.528.1.1007.3.3"
* identifier.value = "SYNTH-PAT-002"
* name.given = "Jamie"
* name.family = "Example"
* birthDate = "1975-01-01"
* gender = #unknown

Instance: CdaServiceRequest002
InstanceOf: ServiceRequestOrderEuImaging
Title: "ServiceRequest: CDA report 002 accession link"
Description: "Minimal profile-compatible order carrying the CDA accession and source indication; the CDA has no separate order identifier."
Usage: #inline
* status = #unknown
* intent = #order
* category[imaging] = $sct#363679005 "Imaging"
* subject = Reference(CdaPatient002)
* identifier[accessionNumber]
  * type.coding[v2-0203-coding] = $v2-0203#ACSN
  * system = "urn:oid:2.16.528.1.1007.3.6"
  * value = "ACC-IMAGING-0002"
{{R4}}* extension[reason].extension[concept].valueCodeableConcept.text = "Right lower-quadrant pain and raised inflammatory markers."
{{R5}}* reason.concept.text = "Right lower-quadrant pain and raised inflammatory markers."

Instance: CdaImagingStudy002
InstanceOf: ImagingStudyEuImaging
Title: "ImagingStudy: CDA report 002"
Description: "Synthetic imaging study identified by the Study Instance UID in CDA report 002."
Usage: #inline
* status = #unknown
* subject = Reference(CdaPatient002)
* started = "2026-12-04T13:30:00+01:00"
* identifier[studyInstanceUid]
  * type = http://dicom.nema.org/resources/ontology/DCM#110180 "Study Instance UID"
  * system = "urn:dicom:uid"
  * value = "urn:oid:1.2.840.113619.2.55.3.604688654.20261204.2"
* insert CdaAccessionReference(CdaServiceRequest002, ACC-IMAGING-0002)

Instance: CdaProcedure002
InstanceOf: ProcedureEuImaging
Title: "Procedure: CDA report 002 imaging acquisition"
Description: "Performed CT service event from CDA report 002, including its source technique narrative."
Usage: #inline
* status = #completed
* code = $loinc#72241-9 "CT abdomen and pelvis with contrast"
* subject = Reference(CdaPatient002)
{{R4}}* performedPeriod.start = "2026-12-04T13:30:00+01:00"
{{R4}}* performedPeriod.end = "2026-12-04T13:45:00+01:00"
{{R5}}* occurrencePeriod.start = "2026-12-04T13:30:00+01:00"
{{R5}}* occurrencePeriod.end = "2026-12-04T13:45:00+01:00"

Instance: CdaNarrativeFinding002
InstanceOf: ObservationNarrativeReport
Title: "Observation: CDA report 002 findings"
Description: "Complete narrative findings from the CDA report 002 Findings section."
Usage: #inline
* status = #final
* subject = Reference(CdaPatient002)
* valueString = "Liver: no focal lesion. Appendix: dilated to 10 mm with periappendiceal fat stranding. No abscess or free intraperitoneal gas."

Instance: CdaNarrativeIndication002
InstanceOf: ObservationNarrativeReport
Title: "Observation: CDA report 002 indication"
Description: "Source indication narrative from the CDA report 002 Indication section."
Usage: #inline
* status = #final
* subject = Reference(CdaPatient002)
* valueString = "Right lower-quadrant pain and raised inflammatory markers."

Instance: CdaNarrativeTechnique002
InstanceOf: ObservationNarrativeReport
Title: "Observation: CDA report 002 technique"
Description: "Source technique narrative from the CDA report 002 Technique section."
Usage: #inline
* status = #final
* subject = Reference(CdaPatient002)
* valueString = "Portal venous phase CT after intravenous contrast. Coronal and sagittal reformats reviewed."

Instance: CdaNarrativeImpression002
InstanceOf: ObservationNarrativeReport
Title: "Observation: CDA report 002 impression"
Description: "Source impression narrative from the CDA report 002 Impression section."
Usage: #inline
* status = #final
* subject = Reference(CdaPatient002)
* valueString = "Acute uncomplicated appendicitis."

Instance: CdaAppendicitisFinding002
InstanceOf: ObservationFindingEuImaging
Title: "Observation: CDA report 002 structured appendicitis finding"
Description: "Structured abnormal finding from the CDA report 002 Findings section."
Usage: #inline
* status = #final
* subject = Reference(CdaPatient002)
* code = $loinc#LA19709-7 "Abnormal"
* valueCodeableConcept = $sct#74400008 "Appendicitis"
* note[+].text = "Appendix dilated to 10 mm with periappendiceal fat stranding."
* insert CdaAccessionReference(CdaServiceRequest002, ACC-IMAGING-0002)

Instance: CdaComposition002
InstanceOf: CompositionEuImaging
Title: "Composition: CDA report 002"
Description: "Document composition corresponding to the synthetic structured CT CDA."
Usage: #inline
* insert CdaReportIdentifier(RAD-REPORT-0002)
* status = #final
* type = $loinc#18748-4 "Diagnostic imaging study"
* insert CdaReportCategories
* subject = Reference(CdaPatient002)
* date = "2026-12-04T14:45:00+01:00"
* language = #en-GB
* title = "CT abdomen and pelvis report"
* author[author] = Reference(CdaPractitionerRole002)
* author[organization] = Reference(CdaReportingOrganization)
* custodian = Reference(CdaCustodianOrganization)
* attester[legalAuthenticator].time = "2026-12-04T14:45:00+01:00"
* attester[legalAuthenticator].party = Reference(CdaPractitionerRole002)
{{R4}}* extension[version].valueString = "1"
{{R5}}* version = "1"
// narrative:generated:begin text (composition-narrative-check v2)
* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p><b>CT abdomen and pelvis report</b></p><p>Report identifier: RAD-REPORT-0002.</p><p>Status: final.</p><p>Issued: 2026-12-04 14:45 +0100.</p><p>Patient: Jamie Example, born 1975-01-01.</p><p>Author and legal authenticator: Dr Taylor Reporter, Example University Hospital Radiology.</p><p>Custodian: Example University Hospital.</p></div>"
// narrative:generated:end text
* section[imagingstudy]
  * title = "Imaging Study"
  * code = $loinc#18726-0 "Radiology studies (set)"
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Study Instance UID: 1.2.840.113619.2.55.3.604688654.20261204.2.</p></div>"
  * entry[imagingstudy] = Reference(CdaImagingStudy002)
* section[order]
  * title = "Order"
  * code = $loinc#55115-0 "Requested imaging studies information Document"
  // narrative:generated:begin section[order] (composition-narrative-check v2)
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Accession number: ACC-IMAGING-0002.</p><p>Indication: Right lower-quadrant pain and raised inflammatory markers.</p><p>No separate order identifier is present in the CDA source.</p></div>"
  // narrative:generated:end section[order]
  * entry[order] = Reference(CdaServiceRequest002)
* section[history]
  * title = "History"
  * code = $loinc#11329-0 "History general Narrative - Reported"
  * emptyReason = http://terminology.hl7.org/CodeSystem/list-empty-reason#unavailable "Unavailable"
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>No separate history section is present in the CDA source.</p></div>"
* section[procedure]
  * title = "Procedure"
  * code = $loinc#55111-9 "Current imaging procedure descriptions Document"
  // narrative:generated:begin section[procedure] (composition-narrative-check v2)
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>CT abdomen and pelvis with contrast, 2026-12-04 13:30 to 13:45 +0100.</p><p>Portal venous phase CT after intravenous contrast. Coronal and sagittal reformats reviewed.</p></div>"
  // narrative:generated:end section[procedure]
  * entry[procedure] = Reference(CdaProcedure002)
* section[findings]
  * title = "Findings"
  * code = $loinc#59776-5 "Findings"
  // narrative:generated:begin section[findings] (composition-narrative-check v2)
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Liver: no focal lesion.</p><p>Appendix: dilated to 10 mm with periappendiceal fat stranding. No abscess or free intraperitoneal gas.</p></div>"
  // narrative:generated:end section[findings]
  * entry[finding][+] = Reference(CdaNarrativeFinding002)
  * entry[finding][+] = Reference(CdaAppendicitisFinding002)
* section[impression]
  * title = "Impression"
  * code = $loinc#19005-8 "Radiology Imaging study [Impression] (narrative)"
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Acute uncomplicated appendicitis.</p></div>"
Instance: CdaDiagnosticReport002
InstanceOf: DiagnosticReportEuImaging
Title: "DiagnosticReport: CDA report 002"
Description: "Computable imaging-report resource corresponding to the structured CT CDA."
Usage: #inline
* insert CdaReportIdentifier(RAD-REPORT-0002)
* status = #final
* code = $loinc#18748-4 "Diagnostic imaging study"
* insert CdaReportCategories
* subject = Reference(CdaPatient002)
* issued = "2026-12-04T14:45:00+01:00"
* performer[organization] = Reference(CdaReportingOrganization)
* resultsInterpreter[author] = Reference(CdaPractitionerRole002)
* insert CdaAccessionReference(CdaServiceRequest002, ACC-IMAGING-0002)
{{R4}}* imagingStudy = Reference(CdaImagingStudy002)
{{R5}}* study = Reference(CdaImagingStudy002)
{{R4}}* extension[DiagnosticReportCompositionR5].valueReference = Reference(CdaComposition002)
{{R5}}* composition = Reference(CdaComposition002)
* result[+] = Reference(CdaNarrativeFinding002)
* result[+] = Reference(CdaNarrativeIndication002)
* result[+] = Reference(CdaNarrativeTechnique002)
* result[+] = Reference(CdaNarrativeImpression002)
* result[+] = Reference(CdaAppendicitisFinding002)
* conclusion = "Acute uncomplicated appendicitis."

Instance: CdaBundle001
InstanceOf: BundleReportEuImaging
Title: "Bundle: CDA report 001 imaging report"
Description: "FHIR document Bundle mapped from the synthetic chest radiograph CDA."
Usage: #example
* identifier
  * system = "urn:oid:2.16.528.1.1007.3.1"
  * value = "RAD-REPORT-0001"
* type = #document
* timestamp = "2026-12-04T14:30:00+01:00"
* entry[CompositionEuImaging]
  * fullUrl = "http://example.org/fhir/Composition/CdaComposition001"
  * resource = CdaComposition001
* entry[DiagnosticReportEuImaging]
  * fullUrl = "http://example.org/fhir/DiagnosticReport/CdaDiagnosticReport001"
  * resource = CdaDiagnosticReport001
* entry[Patient]
  * fullUrl = "http://example.org/fhir/Patient/CdaPatient001"
  * resource = CdaPatient001
* entry[ImagingStudy]
  * fullUrl = "http://example.org/fhir/ImagingStudy/CdaImagingStudy001"
  * resource = CdaImagingStudy001
* entry[requested-procedure]
  * fullUrl = "http://example.org/fhir/ServiceRequest/CdaServiceRequest001"
  * resource = CdaServiceRequest001
* entry[performed-procedure]
  * fullUrl = "http://example.org/fhir/Procedure/CdaProcedure001"
  * resource = CdaProcedure001
* entry[practitioner]
  * fullUrl = "http://example.org/fhir/PractitionerRole/CdaPractitionerRole001"
  * resource = CdaPractitionerRole001
* entry[practitioner][+]
  * fullUrl = "http://example.org/fhir/Practitioner/CdaPractitioner001"
  * resource = CdaPractitioner001
* entry[organization]
  * fullUrl = "http://example.org/fhir/Organization/CdaReportingOrganization"
  * resource = CdaReportingOrganization
* entry[organization][+]
  * fullUrl = "http://example.org/fhir/Organization/CdaCustodianOrganization"
  * resource = CdaCustodianOrganization
* entry[+]
  * fullUrl = "http://example.org/fhir/Observation/CdaNarrativeFinding001"
  * resource = CdaNarrativeFinding001
* entry[+]
  * fullUrl = "http://example.org/fhir/Observation/CdaNarrativeIndication001"
  * resource = CdaNarrativeIndication001
* entry[+]
  * fullUrl = "http://example.org/fhir/Observation/CdaNarrativeImpression001"
  * resource = CdaNarrativeImpression001

Instance: CdaBundle002
InstanceOf: BundleReportEuImaging
Title: "Bundle: CDA report 002 imaging report"
Description: "FHIR document Bundle mapped from the synthetic structured CT CDA."
Usage: #example
* identifier
  * system = "urn:oid:2.16.528.1.1007.3.1"
  * value = "RAD-REPORT-0002"
* type = #document
* timestamp = "2026-12-04T14:45:00+01:00"
* entry[CompositionEuImaging]
  * fullUrl = "http://example.org/fhir/Composition/CdaComposition002"
  * resource = CdaComposition002
* entry[DiagnosticReportEuImaging]
  * fullUrl = "http://example.org/fhir/DiagnosticReport/CdaDiagnosticReport002"
  * resource = CdaDiagnosticReport002
* entry[Patient]
  * fullUrl = "http://example.org/fhir/Patient/CdaPatient002"
  * resource = CdaPatient002
* entry[ImagingStudy]
  * fullUrl = "http://example.org/fhir/ImagingStudy/CdaImagingStudy002"
  * resource = CdaImagingStudy002
* entry[requested-procedure]
  * fullUrl = "http://example.org/fhir/ServiceRequest/CdaServiceRequest002"
  * resource = CdaServiceRequest002
* entry[performed-procedure]
  * fullUrl = "http://example.org/fhir/Procedure/CdaProcedure002"
  * resource = CdaProcedure002
* entry[findings]
  * fullUrl = "http://example.org/fhir/Observation/CdaAppendicitisFinding002"
  * resource = CdaAppendicitisFinding002
* entry[practitioner]
  * fullUrl = "http://example.org/fhir/PractitionerRole/CdaPractitionerRole002"
  * resource = CdaPractitionerRole002
* entry[practitioner][+]
  * fullUrl = "http://example.org/fhir/Practitioner/CdaPractitioner002"
  * resource = CdaPractitioner002
* entry[organization]
  * fullUrl = "http://example.org/fhir/Organization/CdaReportingOrganization"
  * resource = CdaReportingOrganization
* entry[organization][+]
  * fullUrl = "http://example.org/fhir/Organization/CdaCustodianOrganization"
  * resource = CdaCustodianOrganization
* entry[+]
  * fullUrl = "http://example.org/fhir/Observation/CdaNarrativeFinding002"
  * resource = CdaNarrativeFinding002
* entry[+]
  * fullUrl = "http://example.org/fhir/Observation/CdaNarrativeIndication002"
  * resource = CdaNarrativeIndication002
* entry[+]
  * fullUrl = "http://example.org/fhir/Observation/CdaNarrativeTechnique002"
  * resource = CdaNarrativeTechnique002
* entry[+]
  * fullUrl = "http://example.org/fhir/Observation/CdaNarrativeImpression002"
  * resource = CdaNarrativeImpression002
