// The v2-to-FHIR identifiers, codes and author assignment are example-specific agreements.
RuleSet: V2Patient(identifier)
* identifier.system = "http://example.org/ids/patient"
* identifier.value = "{identifier}"
* name.family = "PATIENT"
* name.given = "EXAMPLE"
* birthDate = "1970-01-01"
* gender = #unknown

RuleSet: V2Order(patient, accession, placer, filler, procedure, display)
* status = #unknown
* intent = #order
* category[imaging] = $sct#363679005
* identifier[accessionNumber]
  * type.coding[v2-0203-coding] = $v2-0203#ACSN
  * system = "http://example.org/ids/accession"
  * value = "{accession}"
* identifier[+].system = "http://example.org/ids/placer-order"
* identifier[=].value = "{placer}"
* identifier[+].system = "http://example.org/ids/filler-order"
* identifier[=].value = "{filler}"
* code = http://example.org/fhir/CodeSystem/imaging-v2#{procedure} "{display}"
* subject = Reference({patient})
* requester = Reference(V2PractitionerRole)

RuleSet: V2Study(patient, order, accession, uid)
* status = #unknown
* subject = Reference({patient})
* started = "2026-12-04T10:00:00+01:00"
* identifier[studyInstanceUid]
  * type = http://dicom.nema.org/resources/ontology/DCM#110180 "Study Instance UID"
  * system = "urn:dicom:uid"
  * value = "urn:oid:{uid}"
* basedOn[ServiceRequestOrderEuImagingaccession] = Reference({order})
* basedOn[ServiceRequestOrderEuImagingaccession].identifier
  * type.coding[v2-0203-coding] = $v2-0203#ACSN
  * system = "http://example.org/ids/accession"
  * value = "{accession}"

RuleSet: V2Report(patient, order, study, composition, accession, reportid, procedure, display)
* identifier.system = "http://example.org/ids/report"
* identifier.value = "{reportid}"
* status = #final
* code = http://example.org/fhir/CodeSystem/imaging-v2#{procedure} "{display}"
* category[diagnostic-service] = http://terminology.hl7.org/CodeSystem/v2-0074#RAD
* category[imaging-report] = $loinc#85430-7
* category[imaging] = http://hl7.eu/fhir/{% if isR5 %}eu-{% endif %}health-data-api/CodeSystem/eehrxf-document-priority-category-cs#Medical-Imaging
* subject = Reference({patient})
* effectiveDateTime = "2026-12-04T10:00:00+01:00"
* issued = "2026-12-04T11:30:00+01:00"
* basedOn[ServiceRequestOrderEuImagingaccession] = Reference({order})
* basedOn[ServiceRequestOrderEuImagingaccession].identifier
  * type.coding[v2-0203-coding] = $v2-0203#ACSN
  * system = "http://example.org/ids/accession"
  * value = "{accession}"
* performer[organization] = Reference(V2Organization)
* resultsInterpreter[author] = Reference(V2PractitionerRole)
{{R4}}* imagingStudy = Reference({study})
{{R5}}* study = Reference({study})
{{R4}}* extension[DiagnosticReportCompositionR5].valueReference = Reference({composition})
{{R5}}* composition = Reference({composition})

RuleSet: V2Composition(patient, order, reportid, procedure, display, accession, placer, filler)
* identifier.system = "http://example.org/ids/report"
* identifier.value = "{reportid}"
* status = #final
* type = http://example.org/fhir/CodeSystem/imaging-v2#{procedure} "{display}"
* category[diagnostic-service] = http://terminology.hl7.org/CodeSystem/v2-0074#RAD
* category[imaging-report] = $loinc#85430-7
* category[imaging] = http://hl7.eu/fhir/{% if isR5 %}eu-{% endif %}health-data-api/CodeSystem/eehrxf-document-priority-category-cs#Medical-Imaging
* subject = Reference({patient})
* date = "2026-12-04T11:30:00+01:00"
* author[author] = Reference(V2PractitionerRole)
* author[organization] = Reference(V2Organization)
* title = "{display} report"
* section[order].title = "Order"
* section[order].code = $loinc#55115-0
* section[order].entry[order] = Reference({order})
* section[order].text.status = #generated
* section[order].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>{display}; accession {accession}; placer order {placer}; filler order {filler}. Ordering provider: Alex Reader.</p></div>"
* section[history].title = "History"
* section[history].code = $loinc#11329-0
* section[history].emptyReason = http://terminology.hl7.org/CodeSystem/list-empty-reason#unavailable
* section[history].text.status = #generated
* section[history].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Unavailable.</p></div>"
* section[procedure].title = "Procedure"
* section[procedure].code = $loinc#55111-9
* section[procedure].emptyReason = http://terminology.hl7.org/CodeSystem/list-empty-reason#unavailable
* section[procedure].text.status = #generated
* section[procedure].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Unavailable.</p></div>"

RuleSet: V2Bundle(composition, report, patient, order, study, documentid)
* type = #document
* timestamp = "2026-12-04T11:30:00+01:00"
* identifier.system = "http://example.org/ids/document"
* identifier.value = "{documentid}"
* entry[CompositionEuImaging]
  * fullUrl = "http://example.org/fhir/Composition/{composition}"
  * resource = {composition}
* entry[DiagnosticReportEuImaging]
  * fullUrl = "http://example.org/fhir/DiagnosticReport/{report}"
  * resource = {report}
* entry[Patient]
  * fullUrl = "http://example.org/fhir/Patient/{patient}"
  * resource = {patient}
* entry[requested-procedure]
  * fullUrl = "http://example.org/fhir/ServiceRequest/{order}"
  * resource = {order}
* entry[ImagingStudy]
  * fullUrl = "http://example.org/fhir/ImagingStudy/{study}"
  * resource = {study}
* entry[+]
  * fullUrl = "http://example.org/fhir/PractitionerRole/V2PractitionerRole"
  * resource = V2PractitionerRole
* entry[+]
  * fullUrl = "http://example.org/fhir/Practitioner/V2Practitioner"
  * resource = V2Practitioner
* entry[+]
  * fullUrl = "http://example.org/fhir/Organization/V2Organization"
  * resource = V2Organization

Instance: V2Organization
InstanceOf: $EuOrganization
Usage: #inline
* identifier.system = "http://example.org/ids/organization"
* identifier.value = "EXAMPLE_RAD"
* name = "Example Radiology"

Instance: V2Practitioner
InstanceOf: $EuPractitioner
Usage: #inline
* identifier.system = "http://example.org/ids/practitioner"
* identifier.value = "RAD001"
* name.family = "Reader"
* name.given = "Alex"

Instance: V2PractitionerRole
InstanceOf: $EuPractitionerRole
Usage: #inline
* practitioner = Reference(V2Practitioner)
* organization = Reference(V2Organization)

Instance: V2Patient001
InstanceOf: $EuPatient
Usage: #inline
* insert V2Patient(PAT-0001)

Instance: V2Order001
InstanceOf: ServiceRequestOrderEuImaging
Usage: #inline
* insert V2Order(V2Patient001, ACC-2026-0001, ORD-0001, FILL-0001, CTABD, CT abdomen and pelvis)

Instance: V2Study001
InstanceOf: ImagingStudyEuImaging
Usage: #inline
* insert V2Study(V2Patient001, V2Order001, ACC-2026-0001, 2.25.327642834956984794642116565946246263152)

Instance: V2Narrative001
InstanceOf: ObservationNarrativeReport
Usage: #inline
* status = #final
* subject = Reference(V2Patient001)
* valueString = "Findings: No bowel obstruction or free intraperitoneal air. Impression: No acute abdominal abnormality."

Instance: V2Composition001
InstanceOf: CompositionEuImaging
Usage: #inline
* insert V2Composition(V2Patient001, V2Order001, RPT-2026-0001, CTABD, CT abdomen and pelvis, ACC-2026-0001, ORD-0001, FILL-0001)
* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p><b>CT abdomen and pelvis report</b></p><p>Patient: EXAMPLE PATIENT (PAT-0001). Report: RPT-2026-0001, final, issued 2026-12-04 11:30 +0100. Author: Alex Reader, Example Radiology.</p><p>Order: CT abdomen and pelvis; accession ACC-2026-0001; placer ORD-0001; filler FILL-0001. Ordering provider: Alex Reader.</p><p>History and procedure details: unavailable.</p><p>Findings: No bowel obstruction or free intraperitoneal air. Impression: No acute abdominal abnormality.</p></div>"
* section[report].title = "Report"
* section[report].code = $sct#4201000179104 "Imaging report"
* section[report].entry[narrative-report] = Reference(V2Narrative001)
* section[report].text.status = #generated
* section[report].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Findings: No bowel obstruction or free intraperitoneal air. Impression: No acute abdominal abnormality.</p></div>"

Instance: V2Report001
InstanceOf: DiagnosticReportEuImaging
Usage: #inline
* insert V2Report(V2Patient001, V2Order001, V2Study001, V2Composition001, ACC-2026-0001, RPT-2026-0001, CTABD, CT abdomen and pelvis)
* result = Reference(V2Narrative001)

Instance: V2Bundle001
InstanceOf: BundleReportEuImaging
Usage: #example
* insert V2Bundle(V2Composition001, V2Report001, V2Patient001, V2Order001, V2Study001, v2-document-001)
* entry[+]
  * fullUrl = "http://example.org/fhir/Observation/V2Narrative001"
  * resource = V2Narrative001

Instance: V2Patient002
InstanceOf: $EuPatient
Usage: #inline
* insert V2Patient(PAT-0002)

Instance: V2Order002
InstanceOf: ServiceRequestOrderEuImaging
Usage: #inline
* insert V2Order(V2Patient002, ACC-2026-0002, ORD-0002, FILL-0002, XRCHST, Chest radiograph)

Instance: V2Study002
InstanceOf: ImagingStudyEuImaging
Usage: #inline
* insert V2Study(V2Patient002, V2Order002, ACC-2026-0002, 2.25.177099917122614816519873421984648385289)

Instance: V2Narrative002
InstanceOf: ObservationNarrativeReport
Usage: #inline
* status = #final
* subject = Reference(V2Patient002)
* valueString = "Cardiomediastinal silhouette is within normal limits. No focal airspace opacity or pleural effusion."

Instance: V2Composition002
InstanceOf: CompositionEuImaging
Usage: #inline
* insert V2Composition(V2Patient002, V2Order002, RPT-2026-0002, XRCHST, Chest radiograph, ACC-2026-0002, ORD-0002, FILL-0002)
* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p><b>Chest radiograph report</b></p><p>Patient: EXAMPLE PATIENT (PAT-0002). Report: RPT-2026-0002, final, issued 2026-12-04 11:30 +0100. Author: Alex Reader, Example Radiology.</p><p>Order: Chest radiograph; accession ACC-2026-0002; placer ORD-0002; filler FILL-0002. Ordering provider: Alex Reader.</p><p>History and procedure details: unavailable.</p><p>Findings: Cardiomediastinal silhouette is within normal limits. No focal airspace opacity or pleural effusion.</p><p>Impression: No acute cardiopulmonary abnormality.</p></div>"
* section[findings].title = "Findings"
* section[findings].code = $loinc#59776-5
* section[findings].entry[finding] = Reference(V2Narrative002)
* section[findings].text.status = #generated
* section[findings].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Cardiomediastinal silhouette is within normal limits. No focal airspace opacity or pleural effusion.</p></div>"
* section[impression].code = $loinc#19005-8
* section[impression].title = "Impression"
* section[impression].text.status = #generated
* section[impression].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>No acute cardiopulmonary abnormality.</p></div>"

Instance: V2Report002
InstanceOf: DiagnosticReportEuImaging
Usage: #inline
* insert V2Report(V2Patient002, V2Order002, V2Study002, V2Composition002, ACC-2026-0002, RPT-2026-0002, XRCHST, Chest radiograph)
* result = Reference(V2Narrative002)
* conclusion = "No acute cardiopulmonary abnormality."

Instance: V2Bundle002
InstanceOf: BundleReportEuImaging
Usage: #example
* insert V2Bundle(V2Composition002, V2Report002, V2Patient002, V2Order002, V2Study002, v2-document-002)
* entry[+]
  * fullUrl = "http://example.org/fhir/Observation/V2Narrative002"
  * resource = V2Narrative002

Instance: V2Patient003
InstanceOf: $EuPatient
Usage: #inline
* insert V2Patient(PAT-0003)

Instance: V2Order003
InstanceOf: ServiceRequestOrderEuImaging
Usage: #inline
* insert V2Order(V2Patient003, ACC-2026-0003, ORD-0003, FILL-0003, ECHO, Echocardiography)

Instance: V2Study003
InstanceOf: ImagingStudyEuImaging
Usage: #inline
* insert V2Study(V2Patient003, V2Order003, ACC-2026-0003, 2.25.170468941588820250723474044402316629087)

Instance: V2FindingLVEDD
InstanceOf: ObservationFindingEuImaging
Usage: #inline
* status = #final
* subject = Reference(V2Patient003)
* code = http://example.org/fhir/CodeSystem/imaging-v2#LVEDD "LV end-diastolic diameter"
* valueQuantity = 49 'mm' "mm"

Instance: V2FindingLVEF
InstanceOf: ObservationFindingEuImaging
Usage: #inline
* status = #final
* subject = Reference(V2Patient003)
* code = http://example.org/fhir/CodeSystem/imaging-v2#LVEF "Left ventricular ejection fraction"
* valueQuantity = 61 '%' "%"

Instance: V2Composition003
InstanceOf: CompositionEuImaging
Usage: #inline
* insert V2Composition(V2Patient003, V2Order003, RPT-2026-0003, ECHO, Echocardiography, ACC-2026-0003, ORD-0003, FILL-0003)
* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p><b>Echocardiography report</b></p><p>Patient: EXAMPLE PATIENT (PAT-0003). Report: RPT-2026-0003, final, issued 2026-12-04 11:30 +0100. Author: Alex Reader, Example Radiology.</p><p>Order: Echocardiography; accession ACC-2026-0003; placer ORD-0003; filler FILL-0003. Ordering provider: Alex Reader.</p><p>History and procedure details: unavailable.</p><p>Findings: LV end-diastolic diameter: 49 mm. Left ventricular ejection fraction: 61%.</p><p>Impression: Left ventricular systolic function is preserved.</p></div>"
* section[findings].title = "Findings"
* section[findings].code = $loinc#59776-5
* section[findings].entry[finding][+] = Reference(V2FindingLVEDD)
* section[findings].entry[finding][+] = Reference(V2FindingLVEF)
* section[findings].text.status = #generated
* section[findings].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>LV end-diastolic diameter: 49 mm. Left ventricular ejection fraction: 61%.</p></div>"
* section[impression].code = $loinc#19005-8
* section[impression].title = "Impression"
* section[impression].text.status = #generated
* section[impression].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Left ventricular systolic function is preserved.</p></div>"

Instance: V2Report003
InstanceOf: DiagnosticReportEuImaging
Usage: #inline
* insert V2Report(V2Patient003, V2Order003, V2Study003, V2Composition003, ACC-2026-0003, RPT-2026-0003, ECHO, Echocardiography)
* result[+] = Reference(V2FindingLVEDD)
* result[+] = Reference(V2FindingLVEF)
* conclusion = "Left ventricular systolic function is preserved."

Instance: V2Bundle003
InstanceOf: BundleReportEuImaging
Usage: #example
* insert V2Bundle(V2Composition003, V2Report003, V2Patient003, V2Order003, V2Study003, v2-document-003)
* entry[+]
  * fullUrl = "http://example.org/fhir/Observation/V2FindingLVEDD"
  * resource = V2FindingLVEDD
* entry[+]
  * fullUrl = "http://example.org/fhir/Observation/V2FindingLVEF"
  * resource = V2FindingLVEF
