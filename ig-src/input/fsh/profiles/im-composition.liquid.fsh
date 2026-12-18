Profile: CompositionEuImaging
Parent: $EuComposition
Title: "Composition: Imaging Report"
Description: "Clinical document used to represent a Imaging Report for the scope of the HL7 Europe project."
* . ^short = "Imaging Report composition"
* . ^definition = """
Imaging Report composition.\n
A composition is a set of healthcare-related information that is assembled together into a single logical document that 
provides a single coherent statement of meaning, establishes its own context and that has clinical attestation with regard 
to who is making the statement.\n
While a Composition defines the structure, it does not actually contain the content: rather the full content of a document is contained in a Bundle, 
of which the Composition is the first resource contained.\n
\n
The `text` field of each section SHALL contain a textual representation of all listed entries.
"""
* insert SetFmmAndStatusRule( 1, draft )

{{R5}}* identifier 1..*
{{R4}}* identifier 1..1
  * ^short = "Report identifier"
  * ^definition = "Identifiers assigned to this report by the performer or other systems. It shall be common to several report versions"
  * ^comment = "Composition.identifier SHALL be equal to one of the DiagnosticReport.identifier, if at least one exists"

* extension contains 
    $event-basedOn-url          named basedOn 0..*
    // $information-recipient-url  named informationRecipient 0..* and

* extension[diagnosticReport].valueReference only Reference ( DiagnosticReportEuImaging )
* extension[informationRecipient]
  * ^short = "Information Recipient"
  * ^definition = "This extension corresponds to the clinical recipient of the report. A report is traditionally often written as a letter, the information recipient representes the addressee of the letter (often but not always this is the requester of the report mentioned in the ServiceRequest.requester field)."

// {{R4}}* extension contains $CrossVersion-Composition.version named version 0..1

* subject 1..1

* custodian only Reference( $EuOrganization )
  * ^short = "Organization that manages the Imaging Report"

* attester[validator].party.extension contains DeviceAttesterExt named deviceAttester 0..1

* author 1..*
  // * insert SliceElement( #profile, [[$this.resolve()]] )
  * ^slicing.discriminator.type = #profile
  * ^slicing.discriminator.path = "$this.resolve()"
  * ^slicing.rules = #open
  * ^slicing.ordered = false
* author contains 
    author 0..* and 
    authoringDevice 0..* and
    organization 0..*
* author[author] only Reference( $EuPractitioner or $EuPractitionerRole )
  * ^short = "Healthcare professional who authored the report"
  * ^definition = "The author should identify a healthcare professional."
* author[authoringDevice] only Reference( $EuDevice )
  * ^short = "System used to generate the report"
  * ^definition = "Identifies the Device used to generate the report. Device as the only author SHOULD only be used when a practitioner was not involved in the imaging acquisition or the practitioner is not known."
* author[organization] only Reference( $EuOrganization )
  * ^short = "Organization author"
  * ^definition = "Organization as the only author SHOULD only be used when a practitioner was not involved in the imaging acquisition or the practitioner is not known."

// type of the report. Matching DiagnosticReport.code
// code 
* type from ImagingReportTypesEuVSEuImaging (preferred) 
  * ^short = "Type of Imaging Diagnostic Report"
  * ^definition = "Defines the document type, it is recommended to take this from the suggested LOINC set."

* category 0..*
  * insert SliceElement( #value, $this )
* category contains diagnostic-service 0..1 and imaging-report 1..1 and imaging 1..1
* category[diagnostic-service] from $diagnostic-service-sections (required)
* category[imaging-report] = $loinc#85430-7 //Diagnostic imaging report
  * ^definition = "Defines the category of the report, Diagnostic imaging report."
* category[imaging] = http://hl7.eu/fhir/health-data-api/CodeSystem/document-priority-category-eu-api#Medical-Imaging //Imaging Report
  * ^definition = "Defines the category of the report as defined by the API spec."


* status 

// Relationship to a prior report: replacement or retraction (both use replaces).
// Mirrors the FHIR Clinical Document Composition profile slicing.
* relatesTo ^slicing.discriminator.type = #value
{{R4}}* relatesTo ^slicing.discriminator.path = "code"
{{R5}}* relatesTo ^slicing.discriminator.path = "type"
* relatesTo ^slicing.rules = #open
* relatesTo contains replaced_document 0..1
* relatesTo[replaced_document] ^short = "Prior report this one replaces or retracts"
{{R4}}* relatesTo[replaced_document].code = #replaces
{{R4}}* relatesTo[replaced_document].target[x] only Identifier
{{R4}}* relatesTo[replaced_document].targetIdentifier 1..1
{{R5}}* relatesTo[replaced_document].type = #replaces
{{R5}}* relatesTo[replaced_document].resourceReference 1..1
{{R5}}* relatesTo[replaced_document].resourceReference.identifier 1..1
{{R5}}* relatesTo[replaced_document].resourceReference.reference 0..0


* obeys eu-imaging-comp-status-succession

* section.code 1..1 
* section.emptyReason from SectionEmptyReasonEuImaging (preferred)  
* section obeys eu-imaging-composition-1
* section obeys eu-imaging-composition-2

* section 3..*
  * insert SliceElement( #value, code )
* section contains 
    imagingstudy 0..1  and
    order 1..1 and
    history 1..1 and 
    procedure 1..1 and
    comparison 0..1 and 
    findings 0..1  and 
    impression 0..1 and 
    recommendation 0..1  and 
    communication 0..1  and
    report 0..1 

// ///////////////////////////////// IMAGING STUDY SECTION ///////////////////////////////////////
* section[imagingstudy]
  * ^short = "Imaging Study"
  * ^definition = "This section holds information related to the imaging studies covered by this report."
  * code = $loinc#18726-0
  * entry 
    * insert SliceElement( #profile, $this )
  * entry contains imagingstudy 0..*
  * entry[imagingstudy]
    * ^short = "Imaging Study Reference"
    * ^definition = "This entry holds a reference to the Imaging Study instance that is associated with this Composition."
  * entry[imagingstudy] only Reference(ImagingStudyEuImaging)  

// ///////////////////////////////// ORDER SECTION ///////////////////////////////////////
* section[order]
  * ^short = "Order"
  * ^definition = "This section holds information related to the order for the imaging study."
  * code = $loinc#55115-0 // "Requested imaging studies information Document"
  * obeys eu-imaging-order-id-type and eu-imaging-order-placer-count and eu-imaging-order-imaging-count
  * entry 0..2
    * ^definition = "At most one Placer Order and one Imaging Service Request may be referenced."
    * insert SliceElement( #profile, [[$this.resolve()]] )
  * entry only Reference(ServiceRequestPlacerOrderEuImaging or ImagingServiceRequestEuImaging)
  * entry contains 
      placerOrder 0..1 and
      imagingServiceRequest 0..1

  * entry[placerOrder] only Reference(ServiceRequestPlacerOrderEuImaging)
    * ^short = "Placer Order reference"
  * entry[imagingServiceRequest] only Reference(ImagingServiceRequestEuImaging)
    * ^short = "Imaging Service Request reference"

// // ///////////////////////////////// HISTORY SECTION ///////////////////////////////////////
* section[history]
  * ^short = "History"
  * ^definition = """
  Additional clinical information about the patient or specimen that may affect service delivery or interpretation 
  with information specific for imaging (i.e. Observation, Condition, Device, Medication Administration).
  """
  * code = $loinc#11329-0 // "History general Narrative - Reported"
  * entry 
    * insert SliceElement( #profile, [[$this.resolve()]] )
  * entry contains vitals 0..* and problemlist 0..* and implants 0..* and medication 0..*
  * entry[vitals] only Reference(Observation)
  * entry[problemlist] only Reference(Condition)
  * entry[implants] only Reference(Device)
  * entry[medication] only Reference(MedicationAdministration or MedicationRequest)

// // ///////////////////////////////// PROCEDURE SECTION ///////////////////////////////////////
* section[procedure]
  * ^short = "Procedure"
  * ^definition = "This section holds information related to the (performed) procedure(s) the generated the imaging study."
  * code = $loinc#55111-9 // "Current imaging procedure descriptions Document"
  * entry 
    * insert SliceElement( #profile, [[resolve()]] )
  * entry contains 
      procedure 0..* and adverse-event 0..* and radiation-dose 0..*
  * entry[procedure] only Reference(ProcedureEuImaging)
    * ^short = "The imaging Procedure(s)"
    * ^definition = "A reference the the procedure(s) in which the imaging study was performed."
  * entry[adverse-event] only Reference(AdverseEvent)
    * ^short = "AdverseEvent(s)"
    * ^definition = "Possible AdverseEvents that occurred during the procedure."
  * entry[radiation-dose] only Reference(ObservationRadiationDoseEuImaging)
    * ^short = "Radiation-dose information"
    * ^definition = "Information on radiation the patient was exposed to during the procedure."

// ////////////////// COMPARISON SECTION //////////////////////////
* section[comparison]
  * ^short = "Comparison"
  * ^definition = """
  This section holds the other studies that were considered relevant for comparison with the current study.
  The comparison section MAY refer to content that is not stored in the same PACS or held by the same healthcare provider,
  and the receiver MAY be prepared to fall back to national or cross-national searches to locate the referred study.
  """
  * code = $loinc#18834-2 // "Radiology Comparison study (narrative)"
  * entry
    * insert SliceElement( #profile, [[resolve()]] )
  * entry contains 
      comparedstudy 0..*
  * entry[comparedstudy] only Reference( ImagingStudyEuImaging or ImagingSelectionEuImaging )

// /////////////////// FINDINGS SECTION //////////////////////////
* section[findings]
  * ^short = "Findings"
  * code = $loinc#59776-5 // "Findings"
  * entry
    * insert SliceElement( #profile, [[resolve()]] )
  * entry contains
      finding 0..* and
      image 0..*
  * entry[finding] only Reference(ObservationFindingEuImaging or ObservationNarrativeReport)
    * ^short = "Imaging findings"
{{R4}}  * entry[image] only Reference( Media or MediaKeyImageEuImaging or ImagingSelectionKeyImageEuImaging )
{{R5}}  * entry[image] only Reference( DocumentReference or DocumentReferenceKeyImageEuImaging or ImagingSelectionKeyImageEuImaging )
  * entry[image] ^short = "Images and key images"
{{R4}}  * entry[image] ^definition = "Used to include general images as well as key images. This may be a general image as a `Media` resource, a key image represented as image content (`MediaKeyImageEuImaging`), or a key image identified using DICOM selection data (`ImagingSelectionKeyImageEuImaging`)."
{{R5}}  * entry[image] ^definition = "Used to include general images as well as key images. This may be a general image as a `DocumentReference` resource, a key image represented as image content (`DocumentReferenceKeyImageEuImaging`), or a key image identified using DICOM selection data (`ImagingSelectionKeyImageEuImaging`)."


// /////////////////// IMPRESSION SECTION //////////////////////////
* section[impression]
  * ^short = "Impressions"
  * code = $loinc#19005-8 // "Radiology Imaging study [Impression] (narrative)"
  * entry
    * insert SliceElement( #profile, [[resolve()]] )
  * entry contains 
      impressions 0..* and
      keyimage 0..*
  * entry[impressions] only Reference( ObservationFindingEuImaging or $EuCondition )
    * ^short = "Impressions"
    * ^definition = "What the imaging clinician concluded from the findings. Use an Observation when the impression is an observed (imaging) finding and a Condition when the imaging clinician asserts a diagnosis."
  * entry[keyimage] only Reference(ImagingSelectionKeyImageEuImaging {% if isR4 %} or MediaKeyImageEuImaging {% else %} or DocumentReferenceKeyImageEuImaging {% endif %})

// /////////////////// RECOMMENDATION SECTION //////////////////////////
* section[recommendation]
  * ^short = "Recommendations"
  * code = $loinc#18783-1 // "Radiology Study recommendation (narrative)" 
  * entry
    * insert SliceElement( #profile, $this )
  * entry contains suggestion 0..*
  * entry[suggestion] only Reference($EuCarePlan or $EuServiceRequest)


// /////////////////// COMMUNICATION SECTION //////////////////////////
* section[communication]
  * ^short = "Communications"
// a proper code is needed
  * code = $loinc#73568-8 // "Communication"
  

// /////////////////// FULL-REPORT SECTION //////////////////////////
* section[report]
  * ^short = "Report - all content in one section"
// a proper code is needed
  * code = $sct#4201000179104 "Imaging report"
  * entry
    * insert SliceElement( #profile, $this )
  * entry contains narrative-report 1..*
  * entry[narrative-report] only Reference(ObservationNarrativeReport)

Extension: DeviceAttesterExt
Title: "Extension: Device Attester"
Description: 	"Attester of type Device who validated the document"
* ^context[+].type = #element
* ^context[=].expression = "Composition.attester.party"
* value[x] only Reference(Device)

Invariant: eu-imaging-order-id-type
Description: "An identifier-only Order reference SHALL identify a Placer Order (PLAC) or Imaging Service Request (ACSN)."
Severity: #error
Expression: "entry.where(reference.empty()).all(identifier.type.coding.where(system = 'http://terminology.hl7.org/CodeSystem/v2-0203' and (code = 'PLAC' or code = 'ACSN')).count() = 1)"

Invariant: eu-imaging-order-placer-count
Description: "The Order section SHALL reference at most one Placer Order."
Severity: #error
Expression: "entry.where((resolve().ofType(ServiceRequest).exists() and resolve().ofType(ServiceRequest).identifier.where(type.coding.where(system = 'http://terminology.hl7.org/CodeSystem/v2-0203' and code = 'ACSN').exists()).empty()) or (resolve().ofType(ServiceRequest).empty() and identifier.type.coding.where(system = 'http://terminology.hl7.org/CodeSystem/v2-0203' and code = 'PLAC').exists())).count() <= 1"

Invariant: eu-imaging-order-imaging-count
Description: "The Order section SHALL reference at most one Imaging Service Request."
Severity: #error
Expression: "entry.where((resolve().ofType(ServiceRequest).identifier.where(type.coding.where(system = 'http://terminology.hl7.org/CodeSystem/v2-0203' and code = 'ACSN').exists()).exists()) or (resolve().ofType(ServiceRequest).empty() and identifier.type.coding.where(system = 'http://terminology.hl7.org/CodeSystem/v2-0203' and code = 'ACSN').exists())).count() <= 1"

Invariant: eu-imaging-composition-1
Description: "When a section is empty, the emptyReason element SHALL be present."
Severity: #error 
Expression: "text.exists() or entry.empty().not() or emptyReason.exists() or section.exists() or extension('http://hl7.org/fhir/StructureDefinition/note').value.text.exists()"

Invariant: eu-imaging-composition-2
Description: "A section must contain at least one of text, entries, sub-sections, or an emptyReason."
Severity: #error 
Expression: "text.exists() or entry.exists() or section.exists() or emptyReason.exists()"

// ////////////////////////// Status <-> relatesTo correspondence //////////////////////////

Invariant: eu-imaging-comp-status-succession
Description: "A Composition that replaces or retracts a prior report SHALL have status final or entered-in-error."
* severity = #error
{{R4}}* expression = "relatesTo.where(code = 'replaces').exists() implies status in ('final' | 'entered-in-error')"
{{R5}}* expression = "relatesTo.where(type = 'replaces').exists() implies status in ('final' | 'entered-in-error')"