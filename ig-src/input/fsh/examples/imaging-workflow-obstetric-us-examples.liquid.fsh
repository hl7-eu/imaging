// Obstetric ultrasound workflow scenario.
// A pregnant patient is referred for a second-trimester anomaly scan. The order carries the pregnancy status,
// the gestational age is recorded as an observation and the examined images are referenced by an imaging selection.

Alias: $us-accession-system = http://example.org/myhosptital/accessionsystem

Instance: ObstetricUsPatient
InstanceOf: $EuPatient
Title: "Patient: obstetric ultrasound"
Description: "Pregnant patient referred for a second-trimester anomaly scan."
Usage: #example
* identifier[+]
  * system = "http://example.org/myhospital/patients"
  * value = "OB-000451"
* name
  * use = #official
  * family = "Example"
  * given = "Maria"
* gender = #female
* birthDate = "1994-06-12"

Instance: ObstetricUsOrder
InstanceOf: ServiceRequestOrderEuImaging
Title: "ServiceRequest: obstetric anomaly scan order"
Description: "Order for a second-trimester obstetric ultrasound that carries the pregnancy status as supporting information."
Usage: #example
* identifier[accessionNumber]
  * type
    * coding[+][v2-0203-coding] = $v2-0203#ACSN
    * coding[+][dcm] = http://dicom.nema.org/resources/ontology/DCM#121022 "Accession Number"
  * system = $us-accession-system
  * value = "US-2025-000777"
* status = #completed
* intent = #order
* category[imaging] = $sct#363679005 "Imaging"
* code = $sct#268445003 "Ultrasound scan - obstetric"
* subject = Reference(ObstetricUsPatient)
* authoredOn = "2025-05-02T11:00:00+02:00"
* requester = Reference(PractitionerRoleStructuredReportAuthor)
{{R4}}* reasonCode = $sct#77386006 "Pregnancy"
{{R5}}* reason.concept = $sct#77386006 "Pregnancy"
{{R4}}* supportingInfo[+].display = "Pregnancy status"
{{R4}}* supportingInfo[=].extension[codeableConcept].valueCodeableConcept = $sct#77386006 "Pregnancy"
{{R5}}* supportingInfo[pregnancy].concept = $sct#77386006 "Pregnancy"

Instance: ObstetricUsImagingStudy
InstanceOf: ImagingStudyEuImaging
Title: "ImagingStudy: obstetric anomaly scan"
Description: "Ultrasound study of the second-trimester anomaly scan."
Usage: #example
* identifier[studyInstanceUid]
  * type = http://dicom.nema.org/resources/ontology/DCM#110180 "Study Instance UID"
  * system = "urn:dicom:uid"
  * value = "urn:oid:2.25.417401839215623719184627394017777"
* basedOn[ServiceRequestOrderEuImagingaccession] = Reference(ObstetricUsOrder)
* basedOn[ServiceRequestOrderEuImagingaccession]
  * identifier
    * type
      * coding[+][v2-0203-coding] = $v2-0203#ACSN
      * coding[+][dcm] = http://dicom.nema.org/resources/ontology/DCM#121022 "Accession Number"
    * system = $us-accession-system
    * value = "US-2025-000777"
* modality = http://dicom.nema.org/resources/ontology/DCM#US "Ultrasound"
* extension[anatomical-region].valueCodeableConcept = $sct#63337009 "Abdominopelvic segment of trunk"
* status = #available
* subject = Reference(ObstetricUsPatient)
* started = "2025-05-09T10:00:00+02:00"
{{R4}}* procedureCode = $sct#268445003 "Ultrasound scan - obstetric"
{{R5}}* procedure.concept = $sct#268445003 "Ultrasound scan - obstetric"
// WORKAROUND https://github.com/hapifhir/org.hl7.fhir.core/issues/2748 : IG Publisher 3.0.0 (R5) throws a NullPointerException in ImagingStudy.copy()
// when procedure has only a concept. The procedure.reference.display line below avoids it; remove that line once the issue is resolved.
{{R5}}* procedure.reference.display = "Ultrasound scan - obstetric"
* numberOfSeries = 1
* numberOfInstances = 2
* series[+]
  * uid = "2.25.417401839215623719184627394017777.1"
  * number = 1
  * modality = http://dicom.nema.org/resources/ontology/DCM#US "Ultrasound"
  * description = "Fetal biometry"
  * instance[+]
    * uid = "2.25.417401839215623719184627394017777.1.1"
    * sopClass = urn:ietf:rfc:3986#urn:oid:1.2.840.10008.5.1.4.1.1.6.1 "Ultrasound Image Storage"
    * number = 1
  * instance[+]
    * uid = "2.25.417401839215623719184627394017777.1.2"
    * sopClass = urn:ietf:rfc:3986#urn:oid:1.2.840.10008.5.1.4.1.1.6.1 "Ultrasound Image Storage"
    * number = 2

Instance: ObstetricUsGestationalAge
InstanceOf: ObservationGestationalAgeEuImaging
Title: "Observation: gestational age at anomaly scan"
Description: "Gestational age of 20 weeks at the time of the obstetric anomaly scan."
Usage: #example
* status = #final
* code = $loinc#11884-4 "Gestational age Estimated"
* subject = Reference(ObstetricUsPatient)
* effectiveDateTime = "2025-05-09T10:00:00+02:00"
* valueQuantity = 20 'wk' "week"

Instance: ObstetricUsBiometrySelection
InstanceOf: ImagingSelectionEuImaging
Title: "ImagingSelection: fetal biometry images"
Description: "Selection of the two fetal biometry images of the anomaly scan."
Usage: #example
* subject = Reference(ObstetricUsPatient)
{% if isR5 %}
* status = #available
* code = http://dicom.nema.org/resources/ontology/DCM#113000 "Of Interest"
* derivedFrom[study] = Reference(ObstetricUsImagingStudy)
* studyUid = "2.25.417401839215623719184627394017777"
* seriesUid = "2.25.417401839215623719184627394017777.1"
* instance[+]
  * uid = "2.25.417401839215623719184627394017777.1.1"
  * number = 1
  * sopClass = urn:ietf:rfc:3986#urn:oid:1.2.840.10008.5.1.4.1.1.6.1 "Ultrasound Image Storage"
* instance[+]
  * uid = "2.25.417401839215623719184627394017777.1.2"
  * number = 2
  * sopClass = urn:ietf:rfc:3986#urn:oid:1.2.840.10008.5.1.4.1.1.6.1 "Ultrasound Image Storage"
{% else %}
* code = http://hl7.org/fhir/fhir-types#ImagingSelection
* modifierExtension[status].valueCode = #available
* extension[code].valueCodeableConcept = http://dicom.nema.org/resources/ontology/DCM#113000 "Of Interest"
* extension[derivedFrom][study].valueReference = Reference(ObstetricUsImagingStudy)
* extension[studyUid].valueId = "2.25.417401839215623719184627394017777"
* extension[seriesUid].valueId = "2.25.417401839215623719184627394017777.1"
* extension[instance][+].extension[uid].valueId = "2.25.417401839215623719184627394017777.1.1"
* extension[instance][=].extension[number].valueUnsignedInt = 1
* extension[instance][=].extension[sopClass].valueCoding = urn:ietf:rfc:3986#urn:oid:1.2.840.10008.5.1.4.1.1.6.1 "Ultrasound Image Storage"
* extension[instance][+].extension[uid].valueId = "2.25.417401839215623719184627394017777.1.2"
* extension[instance][=].extension[number].valueUnsignedInt = 2
* extension[instance][=].extension[sopClass].valueCoding = urn:ietf:rfc:3986#urn:oid:1.2.840.10008.5.1.4.1.1.6.1 "Ultrasound Image Storage"
{% endif %}
