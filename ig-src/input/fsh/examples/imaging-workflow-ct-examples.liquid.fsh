// CT pulmonary angiography workflow scenario.
// A patient with acute dyspnoea is referred for a contrast-enhanced chest CT to rule out pulmonary embolism.
// The scenario links order, procedure, device, study, selections, findings, radiation dose and a contrast reaction.

Alias: $ct-accession-system = http://example.org/myhosptital/accessionsystem

RuleSet: CtWorkflowAccession
* basedOn[ServiceRequestOrderEuImagingaccession] = Reference(CtWorkflowOrder)
* basedOn[ServiceRequestOrderEuImagingaccession]
  * identifier
    * type
      * coding[+][v2-0203-coding] = $v2-0203#ACSN
      * coding[+][dcm] = http://dicom.nema.org/resources/ontology/DCM#121022 "Accession Number"
    * system = $ct-accession-system
    * value = "CT-2025-000123"

Instance: CtWorkflowScanner
InstanceOf: DeviceEuImaging
Title: "Device: CT scanner"
Description: "Multi-slice CT scanner that acquired the CT pulmonary angiography study."
Usage: #example
* identifier
  * system = "http://example.org/myhospital/equipment"
  * value = "CT-ROOM-2"
* status = #active
* manufacturer = "Example Medical Systems"
* serialNumber = "SN-CT-0042"
{{R4}}* extension[imagingCategory].valueCodeableConcept = $sct#314789007 "Diagnostic imaging equipment"
{{R4}}* deviceName
{{R4}}  * name = "Example CT 128"
{{R4}}  * type = #model-name
{{R5}}* category[imaging] = $sct#314789007 "Diagnostic imaging equipment"
{{R5}}* name
{{R5}}  * value = "Example CT 128"
{{R5}}  * type = #registered-name
* type = http://dicom.nema.org/resources/ontology/DCM#CT "Computed Tomography"

Instance: CtWorkflowOrder
InstanceOf: ServiceRequestOrderEuImaging
Title: "ServiceRequest: CT pulmonary angiography order"
Description: "Order for a contrast-enhanced chest CT to rule out pulmonary embolism, carrying the accession number and the clinical reason."
Usage: #example
* identifier[accessionNumber]
  * type
    * coding[+][v2-0203-coding] = $v2-0203#ACSN
    * coding[+][dcm] = http://dicom.nema.org/resources/ontology/DCM#121022 "Accession Number"
  * system = $ct-accession-system
  * value = "CT-2025-000123"
* status = #completed
* intent = #order
* category[imaging] = $sct#363679005 "Imaging"
* code = $sct#75385009 "Computed tomography of thorax with contrast"
* subject = Reference(PatientStructuredReport)
* authoredOn = "2025-03-10T08:15:00+01:00"
* requester = Reference(PractitionerRoleStructuredReportAuthor)
{{R4}}* reasonCode = $sct#267036007 "Dyspnea"
{{R5}}* reason.concept = $sct#267036007 "Dyspnea"

Instance: CtWorkflowProcedure
InstanceOf: ProcedureEuImaging
Title: "Procedure: CT pulmonary angiography"
Description: "The performed contrast-enhanced chest CT, showing both the healthcare-professional and the imaging-device performer."
Usage: #example
* status = #completed
* code = $sct#75385009 "Computed tomography of thorax with contrast"
* subject = Reference(PatientStructuredReport)
{{R4}}* performedDateTime = "2025-03-10T09:05:00+01:00"
{{R5}}* occurrenceDateTime = "2025-03-10T09:05:00+01:00"
* performer[performer]
  * function = $sct#223366009 "Healthcare professional"
  * actor = Reference(PractitionerRoleStructuredReportAuthor)
* performer[imaging-device]
  * function = $sct#314789007 "Diagnostic imaging equipment"
  * actor = Reference(CtWorkflowScanner)

Instance: CtWorkflowImagingStudy
InstanceOf: ImagingStudyEuImaging
Title: "ImagingStudy: CT pulmonary angiography"
Description: "CT study with a series that shows all performer roles and instance-level description and frame count."
Usage: #example
* identifier[studyInstanceUid]
  * type = http://dicom.nema.org/resources/ontology/DCM#110180 "Study Instance UID"
  * system = "urn:dicom:uid"
  * value = "urn:oid:2.25.317401839215623719184627394017203"
* insert CtWorkflowAccession
* modality = http://dicom.nema.org/resources/ontology/DCM#CT "Computed Tomography"
* extension[anatomical-region].valueCodeableConcept = $sct#67734004 "Thoracic segment of trunk"
* status = #available
* subject = Reference(PatientStructuredReport)
* started = "2025-03-10T09:05:00+01:00"
{{R4}}* procedureCode = $sct#75385009 "Computed tomography of thorax with contrast"
{{R5}}* procedure.concept = $sct#75385009 "Computed tomography of thorax with contrast"
// WORKAROUND https://github.com/hapifhir/org.hl7.fhir.core/issues/2748 : IG Publisher 3.0.0 (R5) throws a NullPointerException in ImagingStudy.copy()
// when procedure has only a concept. The procedure.reference.display line below avoids it; remove that line once the issue is resolved.
{{R5}}* procedure.reference.display = "Computed tomography of thorax with contrast"
* numberOfSeries = 1
* numberOfInstances = 1
* series[+]
  * uid = "2.25.317401839215623719184627394017203.1"
  * number = 1
  * modality = http://dicom.nema.org/resources/ontology/DCM#CT "Computed Tomography"
  * description = "CTPA arterial phase 1 mm"
  {{R4}}* bodySite = $sct#51185008 "Thoracic structure"
  {{R5}}* bodySite.concept = $sct#51185008 "Thoracic structure"
  * performer[performer]
    * function = http://terminology.hl7.org/CodeSystem/v3-ParticipationType#PRF
    * actor = Reference(PractitionerRoleStructuredReportAuthor)
  * performer[device]
    * function = http://terminology.hl7.org/CodeSystem/v3-ParticipationType#DEV
    * actor = Reference(CtWorkflowScanner)
  * performer[custodian]
    * function = http://terminology.hl7.org/CodeSystem/v3-ParticipationType#CST
    * actor = Reference(OrganizationStructuredReport)
  * performer[organization]
    * function = http://terminology.hl7.org/CodeSystem/v3-ParticipationType#LOC
    * actor = Reference(OrganizationStructuredReport)
  * instance[+]
    * uid = "2.25.317401839215623719184627394017203.1.1"
    * sopClass = urn:ietf:rfc:3986#urn:oid:1.2.840.10008.5.1.4.1.1.2 "CT Image Storage"
    * number = 1
    * extension[instance-description].valueString = "Axial image at the level of the main pulmonary artery"
    * extension[number-of-frames].valueInteger = 1

Instance: CtWorkflowPriorImagingStudy
InstanceOf: ImagingStudyEuImaging
Title: "ImagingStudy: prior chest CT"
Description: "Earlier chest CT of the same patient, used as comparison for the current examination."
Usage: #example
* identifier[studyInstanceUid]
  * type = http://dicom.nema.org/resources/ontology/DCM#110180 "Study Instance UID"
  * system = "urn:dicom:uid"
  * value = "urn:oid:2.25.217401839215623719184627394017111"
* modality = http://dicom.nema.org/resources/ontology/DCM#CT "Computed Tomography"
* status = #available
* subject = Reference(PatientStructuredReport)
* started = "2024-02-14T10:30:00+01:00"
{{R4}}* procedureCode = $sct#169069000 "Computed tomography of chest"
{{R5}}* procedure.concept = $sct#169069000 "Computed tomography of chest"
// WORKAROUND https://github.com/hapifhir/org.hl7.fhir.core/issues/2748 : IG Publisher 3.0.0 (R5) throws a NullPointerException in ImagingStudy.copy()
// when procedure has only a concept. The procedure.reference.display line below avoids it; remove that line once the issue is resolved.
{{R5}}* procedure.reference.display = "Computed tomography of chest"

Instance: CtWorkflowKeyImageSelection
InstanceOf: ImagingSelectionKeyImageEuImaging
Title: "ImagingSelection: CTPA key image"
Description: "Key image showing the filling defect in the right lower lobe pulmonary artery."
Usage: #example
* subject = Reference(PatientStructuredReport)
{% if isR5 %}
* status = #available
* code = http://dicom.nema.org/resources/ontology/DCM#113000 "Of Interest"
* derivedFrom[study] = Reference(CtWorkflowImagingStudy)
* studyUid = "2.25.317401839215623719184627394017203"
* seriesUid = "2.25.317401839215623719184627394017203.1"
* performer[pracRole].actor = Reference(PractitionerRoleStructuredReportAuthor)
* instance[+]
  * uid = "2.25.317401839215623719184627394017203.1.1"
  * number = 1
  * sopClass = urn:ietf:rfc:3986#urn:oid:1.2.840.10008.5.1.4.1.1.2 "CT Image Storage"
{% else %}
* code = http://hl7.org/fhir/fhir-types#ImagingSelection
* modifierExtension[status].valueCode = #available
* extension[code].valueCodeableConcept = http://dicom.nema.org/resources/ontology/DCM#113000 "Of Interest"
* extension[derivedFrom][study].valueReference = Reference(CtWorkflowImagingStudy)
* extension[studyUid].valueId = "2.25.317401839215623719184627394017203"
* extension[seriesUid].valueId = "2.25.317401839215623719184627394017203.1"
* extension[instance].extension[uid].valueId = "2.25.317401839215623719184627394017203.1.1"
* extension[instance].extension[number].valueUnsignedInt = 1
* extension[instance].extension[sopClass].valueCoding = urn:ietf:rfc:3986#urn:oid:1.2.840.10008.5.1.4.1.1.2 "CT Image Storage"
{% endif %}

Instance: CtWorkflowDoseSrSelection
InstanceOf: SrInstanceImagingSelectionEuImaging
Title: "ImagingSelection: radiation dose structured report instance"
Description: "Reference to the DICOM X-Ray Radiation Dose SR object produced by the CT scanner for this study."
Usage: #example
* identifier[sopInstanceUid]
  * type = MissingDicomTerminology#00080018
  * system = "urn:dicom:uid"
  * value = "urn:oid:2.25.317401839215623719184627394017203.99.1"
* subject = Reference(PatientStructuredReport)
{% if isR5 %}
* status = #available
* code = http://dicom.nema.org/resources/ontology/DCM#113701 "X-Ray Radiation Dose Report"
* derivedFrom[study] = Reference(CtWorkflowImagingStudy)
* studyUid = "2.25.317401839215623719184627394017203"
* seriesUid = "2.25.317401839215623719184627394017203.99"
* instance
  * uid = "2.25.317401839215623719184627394017203.99.1"
  * sopClass = urn:ietf:rfc:3986#urn:oid:1.2.840.10008.5.1.4.1.1.88.67 "X-Ray Radiation Dose SR Storage"
{% else %}
* code = http://hl7.org/fhir/fhir-types#ImagingSelection
* modifierExtension[status].valueCode = #available
* extension[code].valueCodeableConcept = http://dicom.nema.org/resources/ontology/DCM#113000 "Of Interest"
* extension[derivedFrom][study].valueReference = Reference(CtWorkflowImagingStudy)
* extension[studyUid].valueId = "2.25.317401839215623719184627394017203"
* extension[seriesUid].valueId = "2.25.317401839215623719184627394017203.99"
* extension[instance].extension[uid].valueId = "2.25.317401839215623719184627394017203.99.1"
* extension[instance].extension[sopClass].valueCoding = urn:ietf:rfc:3986#urn:oid:1.2.840.10008.5.1.4.1.1.88.67 "X-Ray Radiation Dose SR Storage"
{% endif %}

Instance: CtWorkflowRadiationDose
InstanceOf: ObservationRadiationDoseEuImaging
Title: "Observation: CTPA radiation dose summary"
Description: "Radiation dose summary linked to the order, the performed procedure, the CT scanner, the source study and the Radiation Dose SR instance."
Usage: #example
* status = #final
* code = $loinc#73569-6 "Radiation exposure and protection information [Description] Document Diagnostic imaging"
* subject = Reference(PatientStructuredReport)
* effectiveDateTime = "2025-03-10T09:05:00+01:00"
* insert CtWorkflowAccession
* partOf = Reference(CtWorkflowProcedure)
* device = Reference(CtWorkflowScanner)
* derivedFrom[study] = Reference(CtWorkflowImagingStudy)
* derivedFrom[study]
  * identifier
    * type = $dcm#110180 "Study Instance UID"
    * system = "urn:dicom:uid"
    * value = "urn:oid:2.25.317401839215623719184627394017203"
* derivedFrom[dicomSrInstance]
  * identifier
    * type = MissingDicomTerminology#00080018 "SOP Instance UID"
    * system = "urn:dicom:uid"
    * value = "urn:oid:2.25.317401839215623719184627394017203.99.1"
{% if isR5 %}
* derivedFrom[dicomSrInstance] = Reference(CtWorkflowDoseSrSelection)
{% else %}
// R4: Observation.derivedFrom cannot target the Basic-based ImagingSelection; the link is conveyed with the cross-version extension on the derivedFrom element.
* derivedFrom[dicomSrInstance].extension[+].url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-Observation.derivedFrom"
* derivedFrom[dicomSrInstance].extension[=].valueReference = Reference(CtWorkflowDoseSrSelection)
{% endif %}
* valueString = "CTDIvol 6.2 mGy; DLP 215 mGy·cm (1 irradiation event)."

Instance: CtWorkflowFinding
InstanceOf: ObservationFindingEuImaging
Title: "Observation: pulmonary embolism finding"
Description: "Finding of an acute pulmonary embolism in the right lower lobe, identified by its DICOM Observation UID and linked to the order."
Usage: #example
* identifier[observationUid]
  * type = MissingDicomTerminology#0040A171
  * system = "urn:dicom:uid"
  * value = "urn:oid:2.25.317401839215623719184627394017203.500.1"
* status = #final
* insert CtWorkflowAccession
* code = $sct#59282003 "Pulmonary embolism"
* subject = Reference(PatientStructuredReport)
* effectiveDateTime = "2025-03-10T09:05:00+01:00"
* bodySite = $sct#266005 "Structure of lower lobe of right lung"
* valueCodeableConcept = $sct#52101004 "Present"
{{R5}}* derivedFrom = Reference(CtWorkflowKeyImageSelection)
{{R4}}* derivedFrom = Reference(CtWorkflowImagingStudy)

Instance: CtWorkflowNarrative
InstanceOf: ObservationNarrativeReport
Title: "Observation: CTPA narrative report"
Description: "Narrative report text with XHTML and Markdown renderings."
Usage: #example
* status = #final
* code = $loinc#18782-3 "Radiology Study observation (narrative)"
* subject = Reference(PatientStructuredReport)
* effectiveDateTime = "2025-03-10T09:40:00+01:00"
* insert CtWorkflowAccession
* valueString = "Filling defect in the right lower lobe segmental pulmonary artery, consistent with acute pulmonary embolism. No right heart strain. Compared with the CT of 14 February 2024."
* valueString.extension[renderingXhtml].valueString = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Filling defect in the <b>right lower lobe</b> segmental pulmonary artery, consistent with acute pulmonary embolism.</p><p>No right heart strain. Compared with the CT of 14 February 2024.</p></div>"
* valueString.extension[renderingMarkdown].valueMarkdown = "Filling defect in the **right lower lobe** segmental pulmonary artery, consistent with acute pulmonary embolism.\n\nNo right heart strain. Compared with the CT of 14 February 2024."

Instance: CtWorkflowContrastAllergy
InstanceOf: $EuAllergyIntolerance
Title: "AllergyIntolerance: iodinated contrast media"
Description: "Known allergy to iodinated contrast media that contributed to the contrast reaction."
Usage: #example
* clinicalStatus = http://terminology.hl7.org/CodeSystem/allergyintolerance-clinical#active
* verificationStatus = http://terminology.hl7.org/CodeSystem/allergyintolerance-verification#confirmed
* code = $sct#293637006 "Allergy to contrast media"
* patient = Reference(PatientStructuredReport)

Instance: CtWorkflowContrastReaction
InstanceOf: AdverseEventEuImaging
Title: "AdverseEvent: mild contrast reaction"
Description: "Mild urticarial reaction after contrast injection, with the CT procedure as suspect entity and the known contrast allergy as contributing history."
Usage: #example
* actuality = #actual
* subject = Reference(PatientStructuredReport)
{{R4}}* date = "2025-03-10T09:10:00+01:00"
{{R5}}* occurrenceDateTime = "2025-03-10T09:10:00+01:00"
{% if isR5 %}
* status = #completed
* code = $sct#126485001 "Urticaria"
* suspectEntity[procedure].instanceReference = Reference(CtWorkflowProcedure)
* contributingFactor[allergy].itemReference = Reference(CtWorkflowContrastAllergy)
{% else %}
* event = $sct#126485001 "Urticaria"
* suspectEntity[procedure].instance = Reference(CtWorkflowProcedure)
* subjectMedicalHistory[allergy] = Reference(CtWorkflowContrastAllergy)
{% endif %}

Instance: CtWorkflowKeyImageDocRef
{{R4}}InstanceOf: MediaKeyImageEuImaging
{{R5}}InstanceOf: DocumentReferenceKeyImageEuImaging
{{R4}}Title: "Media: CTPA key image rendering"
{{R5}}Title: "DocumentReference: CTPA key image rendering"
Description: "Rendered JPEG of the CTPA key image, identified by its DICOM series and SOP instance UIDs and linked to the order through the accession number."
Usage: #example
{% if isR4 %}
* status = #completed
* type = http://terminology.hl7.org/CodeSystem/media-type#image "Image"
* subject = Reference(PatientStructuredReport)
* identifier[seriesInstanceUid]
  * type = http://dicom.nema.org/resources/ontology/DCM#112002 "Series Instance UID"
  * system = "urn:ietf:rfc:3986"
  * value = "urn:oid:2.25.317401839215623719184627394017203.1"
* identifier[sopClassInstanceUid]
  * type = MissingDicomTerminology#00080018
  * system = "urn:ietf:rfc:3986"
  * value = "urn:oid:2.25.317401839215623719184627394017203.1.1"
* modality = http://dicom.nema.org/resources/ontology/DCM#CT "Computed Tomography"
* content
  * contentType = #image/jpeg
  * url = "http://example.org/wado/studies/2.25.317401839215623719184627394017203/series/2.25.317401839215623719184627394017203.1/instances/2.25.317401839215623719184627394017203.1.1/rendered"
* insert CtWorkflowAccession
{% else %}
* status = #current
* subject = Reference(PatientStructuredReport)
* identifier[seriesInstanceUid]
  * type = http://dicom.nema.org/resources/ontology/DCM#112002 "Series Instance UID"
  * system = "urn:ietf:rfc:3986"
  * value = "urn:oid:2.25.317401839215623719184627394017203.1"
* identifier[sopClassInstanceUid]
  * type = MissingDicomTerminology#00080018
  * system = "urn:ietf:rfc:3986"
  * value = "urn:oid:2.25.317401839215623719184627394017203.1.1"
{{R5}}* modality = http://dicom.nema.org/resources/ontology/DCM#CT "Computed Tomography"
* insert CtWorkflowAccession
{% endif %}
{% if isR5 %}
* category[imkeyimages]
  * coding[keyimagecode] = $loinc#55113-5 "Key images Document Radiology"
* author[performer] = Reference(PractitionerRoleStructuredReportAuthor)
* content[content]
  * attachment
    * contentType = #image/jpeg
    * url = "http://example.org/wado/studies/2.25.317401839215623719184627394017203/series/2.25.317401839215623719184627394017203.1/instances/2.25.317401839215623719184627394017203.1.1/rendered"
  * extension[thumbnail]
    * url = $document-reference-thumbnail-url
    * valueBoolean = false
{% endif %}

Instance: CtWorkflowNarrativeAttachment
InstanceOf: ObservationNarrativeReport
Title: "Observation: CTPA narrative report as PDF"
Description: "Narrative report conveyed as a PDF attachment instead of plain text. In R4 the attachment is carried by the cross-version extension on valueString."
Usage: #example
* status = #final
* code = $loinc#18782-3 "Radiology Study observation (narrative)"
* subject = Reference(PatientStructuredReport)
* effectiveDateTime = "2025-03-10T09:40:00+01:00"
* insert CtWorkflowAccession
{% if isR5 %}
* valueAttachment
  * contentType = #application/pdf
  * language = #en-GB
  * url = "http://example.org/reports/CT-2025-000123.pdf"
  * title = "CTPA report"
{% else %}
* valueString = "See attached PDF report."
* valueString.extension[valueAttachment].valueAttachment
  * contentType = #application/pdf
  * language = #en-GB
  * url = "http://example.org/reports/CT-2025-000123.pdf"
  * title = "CTPA report"
{% endif %}

Instance: CtWorkflowDyspnoea
InstanceOf: Condition
Title: "Condition: acute dyspnoea"
Description: "Presenting complaint that prompted the CT pulmonary angiography request."
Usage: #example
* clinicalStatus = http://terminology.hl7.org/CodeSystem/condition-clinical#active
* code = $sct#267036007 "Dyspnea"
* subject = Reference(PatientStructuredReport)
* onsetDateTime = "2025-03-09"

Instance: CtWorkflowFollowUp
InstanceOf: ServiceRequest
Title: "ServiceRequest: anticoagulation follow-up"
Description: "Recommendation to start anticoagulation and review the patient in the thrombosis clinic."
Usage: #example
* status = #draft
* intent = #proposal
{{R4}}* code.text = "Thrombosis clinic follow-up"
{{R5}}* code.concept.text = "Thrombosis clinic follow-up"
* subject = Reference(PatientStructuredReport)

Instance: CtWorkflowCriticalResultCall
InstanceOf: Communication
Title: "Communication: critical result notification"
Description: "Phone notification of the pulmonary embolism to the referring emergency physician."
Usage: #example
* status = #completed
* subject = Reference(PatientStructuredReport)
* sent = "2025-03-10T10:05:00+01:00"
* medium = http://terminology.hl7.org/CodeSystem/v3-ParticipationMode#PHONE "telephone"
{{R4}}* payload[+].contentString = "Acute right lower lobe pulmonary embolism."
{{R5}}* payload[+].contentCodeableConcept.text = "Acute right lower lobe pulmonary embolism."

Instance: CtWorkflowDiagnosticReport
InstanceOf: DiagnosticReportEuImaging
Title: "DiagnosticReport: CT pulmonary angiography report"
Description: "Complete CTPA report linking the order, study, prior comparison study, procedure, radiation dose, contrast reaction, findings, key images, impression and recommendation."
Usage: #example
* identifier
  * system = "http://example.org/myhosptital/reportidentifiers"
  * value = "RPT-CT-2025-000123"
* status = #final
* effectiveDateTime = "2025-03-10T09:40:00+01:00"
* issued = "2025-03-10T10:15:00+01:00"
* language = #en-GB
* insert CtWorkflowAccession
* code = $loinc#24627-2 "CT Chest"
* category[diagnostic-service] = http://terminology.hl7.org/CodeSystem/v2-0074#RAD "Radiology"
* category[imaging] = http://hl7.eu/fhir/{% if isR5 %}eu-{% endif %}health-data-api/CodeSystem/eehrxf-document-priority-category-cs#Medical-Imaging
* category[imaging-report] = $loinc#85430-7
* subject = Reference(PatientStructuredReport)
* extension[anatomical-region].valueCodeableConcept = $sct#67734004 "Thoracic segment of trunk"
{{R4}}* imagingStudy[+] = Reference(CtWorkflowImagingStudy)
{{R5}}* study[+] = Reference(CtWorkflowImagingStudy)
* performer[organization] = Reference(OrganizationStructuredReport)
* resultsInterpreter[author] = Reference(PractitionerRoleStructuredReportAuthor)
{{R4}}* extension[DiagnosticReportCompositionR5].valueReference = Reference(CtWorkflowComposition)
{{R5}}* composition = Reference(CtWorkflowComposition)
* extension[patientHistory][+].valueReference = Reference(CtWorkflowDyspnoea)
* extension[patientHistory][+].valueReference = Reference(CtWorkflowContrastAllergy)
* extension[comparison][+].valueReference = Reference(CtWorkflowPriorImagingStudy)
* extension[procedure][+].valueReference = Reference(CtWorkflowProcedure)
* extension[procedure][+].valueReference = Reference(CtWorkflowContrastReaction)
* extension[procedure][+].valueReference = Reference(CtWorkflowRadiationDose)
* extension[impression][+].valueReference = Reference(CtWorkflowFinding)
* extension[recommendation][+].valueReference = Reference(CtWorkflowFollowUp)
* extension[communication][+].valueReference = Reference(CtWorkflowCriticalResultCall)
* result[+] = Reference(CtWorkflowFinding)
* result[+] = Reference(CtWorkflowNarrative)
* conclusion = "Acute pulmonary embolism in the right lower lobe segmental artery. No right heart strain."
* presentedForm
  * contentType = #application/pdf
  * language = #en-GB
  * url = "http://example.org/reports/CT-2025-000123.pdf"
{{R5}}  * pages = 2

Instance: CtWorkflowComposition
InstanceOf: CompositionEuImaging
Title: "Composition: CT pulmonary angiography report"
Description: "Document view of the CTPA report with all report sections, a legal authenticator and a result validator attested by the scanner software."
Usage: #example
* identifier
  * system = "http://example.org/myhosptital/reportidentifiers"
  * value = "RPT-CT-2025-000123"
* extension[basedOn]
  * url = "http://hl7.org/fhir/StructureDefinition/event-basedOn"
  * valueReference
    * reference = "ServiceRequest/CtWorkflowOrder"
    * type = #ServiceRequest
    * identifier
      * type
        * coding[+] = $v2-0203#ACSN
        * coding[+] = http://dicom.nema.org/resources/ontology/DCM#121022 "Accession Number"
      * system = $ct-accession-system
      * value = "CT-2025-000123"
* extension[diagnosticReport].valueReference = Reference(CtWorkflowDiagnosticReport)
{{R4}}* extension[version].valueString = "1"
{{R5}}* version = "1"
* status = #final
* language = #en-GB
* type = $loinc#24627-2 "CT Chest"
* category[diagnostic-service] = http://terminology.hl7.org/CodeSystem/v2-0074#RAD "Radiology"
* category[imaging] = http://hl7.eu/fhir/{% if isR5 %}eu-{% endif %}health-data-api/CodeSystem/eehrxf-document-priority-category-cs#Medical-Imaging
* category[imaging-report] = $loinc#85430-7
* subject = Reference(PatientStructuredReport)
* date = "2025-03-10T10:15:00+01:00"
* author[author] = Reference(PractitionerRoleStructuredReportAuthor)
* author[organization] = Reference(OrganizationStructuredReport)
* custodian = Reference(OrganizationStructuredReport)
* title = "CT pulmonary angiography"
* attester[legalAuthenticator]
  * mode = http://hl7.org/fhir/composition-attestation-mode#legal
  * time = "2025-03-10T10:15:00+01:00"
  * party = Reference(PractitionerStructuredReportAuthor)
* attester[validator]
  * mode = http://hl7.org/fhir/composition-attestation-mode#professional
  * time = "2025-03-10T09:30:00+01:00"
  * party.extension[deviceAttester].valueReference = Reference(CtWorkflowScanner)
// narrative:generated:begin text (composition-narrative-check v1)
* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" xml:lang=\"en-GB\" lang=\"en-GB\"><p><b>CT pulmonary angiography</b> &#8212; final report.</p><table class=\"grid\"><tr><th>Patient</th><td>3D TEE 2D (born 1976-04-29)</td></tr><tr><th>Author</th><td>Ph.D. Philips van de JOCHEMSEN, Prof. (Cardiology)</td></tr><tr><th>Organisation</th><td>Ultrasound centrum</td></tr><tr><th>Date</th><td>2025-03-10 10:15</td></tr><tr><th>Report identifier</th><td>RPT-CT-2025-000123</td></tr><tr><th>Accession number</th><td>CT-2025-000123</td></tr></table></div>"
// narrative:generated:end text
* section[imagingstudy]
  * title = "Imaging Study"
  * code = $loinc#18726-0 "Radiology studies (set)"
  // narrative:generated:begin section[imagingstudy] (composition-narrative-check v1)
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" xml:lang=\"en-GB\" lang=\"en-GB\"><table class=\"grid\"><tr><th>Modality</th><th>Procedure</th><th>Body site</th><th>Started</th><th>Series / instances</th><th>Study Instance UID</th></tr><tr><td>CT</td><td>Computed tomography of thorax with contrast</td><td>Thoracic structure</td><td>2025-03-10 09:05</td><td>1 / 1</td><td>2.25.317401839215623719184627394017203</td></tr></table></div>"
  // narrative:generated:end section[imagingstudy]
  * entry[imagingstudy][+] = Reference(CtWorkflowImagingStudy)
* section[order]
  * title = "Order"
  * code = $loinc#55115-0 "Requested imaging studies information Document"
  // narrative:generated:begin section[order] (composition-narrative-check v1)
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" xml:lang=\"en-GB\" lang=\"en-GB\"><table class=\"grid\"><tr><th>Requested procedure</th><td>Computed tomography of thorax with contrast</td></tr><tr><th>Accession number</th><td>CT-2025-000123</td></tr><tr><th>Requester</th><td>Ph.D. Philips van de JOCHEMSEN, Prof.</td></tr><tr><th>Reason</th><td>Dyspnea</td></tr><tr><th>Requested</th><td>2025-03-10 08:15</td></tr></table></div>"
  // narrative:generated:end section[order]
  * entry[order][+] = Reference(CtWorkflowOrder)
* section[history]
  * title = "History"
  * code = $loinc#11329-0 "History general Narrative - Reported"
  // narrative:generated:begin section[history] (composition-narrative-check v1)
  * text.status = #additional
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" xml:lang=\"en-GB\" lang=\"en-GB\"><ul><li>Dyspnea (active, onset 2025-03-09)</li><li>Known allergy to contrast media (active, confirmed)</li></ul></div>"
  // narrative:generated:end section[history]
  * entry[problemlist][+] = Reference(CtWorkflowDyspnoea)
* section[procedure]
  * title = "Procedure"
  * code = $loinc#55111-9 "Current imaging procedure descriptions Document"
  // narrative:generated:begin section[procedure] (composition-narrative-check v1)
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" xml:lang=\"en-GB\" lang=\"en-GB\"><table class=\"grid\"><tr><th>Procedure</th><td>Computed tomography of thorax with contrast, 2025-03-10 09:05</td></tr><tr><th>Performed by</th><td>Ph.D. Philips van de JOCHEMSEN, Prof.; CT scanner CT-ROOM-2 (Example Medical Systems)</td></tr><tr><th>Radiation dose</th><td>CTDIvol 6.2 mGy; DLP 215 mGy&#183;cm (1 irradiation event).</td></tr><tr><th>Adverse event</th><td>Urticaria at 2025-03-10 09:10 (contrast reaction)</td></tr></table></div>"
  // narrative:generated:end section[procedure]
  * entry[procedure][+] = Reference(CtWorkflowProcedure)
* section[comparison]
  * title = "Comparison"
  * code = $loinc#18834-2 "Radiology Comparison study (narrative)"
  // narrative:generated:begin section[comparison] (composition-narrative-check v1)
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" xml:lang=\"en-GB\" lang=\"en-GB\"><ul><li>CT &#8212; Computed tomography of chest, 2024-02-14 10:30</li></ul></div>"
  // narrative:generated:end section[comparison]
  * entry[comparedstudy][+] = Reference(CtWorkflowPriorImagingStudy)
* section[findings]
  * title = "Findings"
  * code = $loinc#59776-5 "Procedure findings Narrative"
  // narrative:generated:begin section[findings] (composition-narrative-check v1)
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" xml:lang=\"en-GB\" lang=\"en-GB\"><ul><li><b>Pulmonary embolism</b>: present &#8212; structure of lower lobe of right lung.</li><li><a href=\"{% if isR5 %}ImagingSelection{% else %}Basic{% endif %}-CtWorkflowKeyImageSelection.html\">CTPA key image</a>: filling defect in the right lower lobe pulmonary artery.</li><li><a href=\"{% if isR5 %}DocumentReference{% else %}Media{% endif %}-CtWorkflowKeyImageDocRef.html\">Rendered CTPA key image</a> (image/jpeg).</li></ul></div>"
  // narrative:generated:end section[findings]
  * entry[finding][+] = Reference(CtWorkflowFinding)
  * entry[image][+] = Reference(CtWorkflowKeyImageSelection)
  * entry[image][+] = Reference(CtWorkflowKeyImageDocRef)
* section[impression]
  * title = "Impression"
  * code = $loinc#19005-8 "Radiology Imaging study [Impression] (narrative)"
  // narrative:generated:begin section[impression] (composition-narrative-check v1)
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" xml:lang=\"en-GB\" lang=\"en-GB\"><p>Pulmonary embolism in the lower lobe of the right lung.</p></div>"
  // narrative:generated:end section[impression]
  * entry[impressions][+] = Reference(CtWorkflowFinding)
* section[recommendation]
  * title = "Recommendation"
  * code = $loinc#18783-1 "Radiology Study recommendation (narrative)"
  // narrative:generated:begin section[recommendation] (composition-narrative-check v1)
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" xml:lang=\"en-GB\" lang=\"en-GB\"><ul><li>Thrombosis clinic follow-up (proposed)</li></ul></div>"
  // narrative:generated:end section[recommendation]
  * entry[suggestion][+] = Reference(CtWorkflowFollowUp)
* section[communication]
  * title = "Communication"
  * code = $loinc#73568-8 "Communication of critical results [Description] Document"
  // narrative:generated:begin section[communication] (composition-narrative-check v1)
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" xml:lang=\"en-GB\" lang=\"en-GB\"><p>Critical result communicated by telephone on 2025-03-10 at 10:05: Acute right lower lobe pulmonary embolism.</p></div>"
  // narrative:generated:end section[communication]
  * entry[+] = Reference(CtWorkflowCriticalResultCall)
* section[report]
  * title = "Report"
  // narrative:generated:begin section[report] (composition-narrative-check v1)
  * text.status = #generated
  * text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" xml:lang=\"en-GB\" lang=\"en-GB\"><p>Filling defect in the <b>right lower lobe</b> segmental pulmonary artery, consistent with acute pulmonary embolism.</p><p>No right heart strain. Compared with the CT of 14 February 2024.</p></div>"
  // narrative:generated:end section[report]
  * entry[narrative-report][+] = Reference(CtWorkflowNarrative)

Instance: CtWorkflowMinimalMetadataReport
InstanceOf: DiagnosticReportEuImagingMinimalMetadata
Title: "DiagnosticReport: CT pulmonary angiography report metadata"
Description: "Metadata-only view of the CTPA report, as exchanged when the order and study are referenced both as resources and by accession number or Study Instance UID only."
Usage: #example
* identifier
  * system = "http://example.org/myhosptital/reportidentifiers"
  * value = "RPT-CT-2025-000123"
* status = #final
* effectiveDateTime = "2025-03-10T09:40:00+01:00"
* issued = "2025-03-10T10:15:00+01:00"
* code = $loinc#24627-2 "CT Chest"
* category[diagnostic-service] = http://terminology.hl7.org/CodeSystem/v2-0074#RAD "Radiology"
* category[imaging] = http://hl7.eu/fhir/{% if isR5 %}eu-{% endif %}health-data-api/CodeSystem/eehrxf-document-priority-category-cs#Medical-Imaging
* category[imaging-report] = $loinc#85430-7
* subject = Reference(PatientStructuredReport)
* extension[anatomical-region].valueCodeableConcept = $sct#67734004 "Thoracic segment of trunk"
* basedOn[order-resource] = Reference(CtWorkflowOrder)
* basedOn[order-identifier].identifier
  * type
    * coding[v2-0203-coding] = $v2-0203#ACSN
    * coding[dcm] = http://dicom.nema.org/resources/ontology/DCM#121022 "Accession Number"
  * system = $ct-accession-system
  * value = "CT-2025-000123"
{{R4}}* imagingStudy[study-resource] = Reference(CtWorkflowImagingStudy)
{{R4}}* imagingStudy[study-identifier].identifier
{{R5}}* study[study-resource] = Reference(CtWorkflowImagingStudy)
{{R5}}* study[study-identifier].identifier
  * type = http://dicom.nema.org/resources/ontology/DCM#110180 "Study Instance UID"
  * system = "urn:dicom:uid"
  * value = "urn:oid:2.25.317401839215623719184627394017203"
* performer[organization] = Reference(OrganizationStructuredReport)
* resultsInterpreter[author] = Reference(PractitionerRoleStructuredReportAuthor)
* extension[comparison][+].valueReference = Reference(CtWorkflowPriorImagingStudy)
* extension[procedure][+].valueReference = Reference(CtWorkflowProcedure)
* extension[impression][+].valueReference = Reference(CtWorkflowFinding)
* result[+] = Reference(CtWorkflowNarrative)
* conclusion = "Acute pulmonary embolism in the right lower lobe segmental artery. No right heart strain."
