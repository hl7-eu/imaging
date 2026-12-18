Instance: BundleReportStructured
InstanceOf: BundleReportEuImaging
Title: "Bundle: Imaging Report structured"
Description: "Document bundle grouping resources in the structured example."
Usage: #example
* id = "bundle-report-structured"
* timestamp = "2025-09-05T00:00:00Z"
* type = #document
* identifier
  * system = "http://example.org/myhosptital/reportidentifiers"
  * value = "aspecificidentifier" // invented - not there in the report
* entry[CompositionEuImaging][+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Composition/CompositionStructured"
  * resource = CompositionStructured
* entry[DiagnosticReportEuImaging][+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/DiagnosticReport/DiagnosticReportStructured"
  * resource = DiagnosticReportStructured
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Patient/PatientStructuredReport"
  * resource = PatientStructuredReport
* entry[ImagingStudy][+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/ImagingStudy/ImagingStudyStructuredReport"
  * resource = ImagingStudyStructuredReport
* entry[placer-order][+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/ServiceRequest/PlacerOrderStructured1"
  * resource = PlacerOrderStructured1
* entry[placer-order][+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/ServiceRequest/PlacerOrderStructured2"
  * resource = PlacerOrderStructured2
* entry[imaging-service-request][+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/ServiceRequest/ImagingServiceRequestStructured"
  * resource = ImagingServiceRequestStructured
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/PractitionerRole/PractitionerRoleStructuredReportAuthor"
  * resource = PractitionerRoleStructuredReportAuthor
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Practitioner/PractitionerStructuredReportAuthor"
  * resource = PractitionerStructuredReportAuthor
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Organization/OrganizationStructuredReport"
  * resource = OrganizationStructuredReport
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/WeightObservation"
  * resource = WeightObservation
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/HeightObservation"
  * resource = HeightObservation
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/BPObservation"
  * resource = BPObservation
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/HRObservation"
  * resource = HRObservation
* entry[+]
{{R4}}  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Media/WMSIImage"
{{R5}}  * fullUrl = "http://hl7.eu/fhir/imaging-r5/DocumentReference/WMSIImage"
  * resource = WMSIImage
{{R4}}* entry[+]
{{R4}}  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Media/StructuredKeyImageRestR4"
{{R4}}  * resource = StructuredKeyImageRestR4
{{R4}}* entry[+]
{{R4}}  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Media/StructuredKeyImageStressR4"
{{R4}}  * resource = StructuredKeyImageStressR4
{{R5}}* entry[+]
{{R5}}  * fullUrl = "http://hl7.eu/fhir/imaging-r5/DocumentReference/StructuredKeyImageRest"
{{R5}}  * resource = StructuredKeyImageRest
{{R5}}* entry[+]
{{R5}}  * fullUrl = "http://hl7.eu/fhir/imaging-r5/DocumentReference/StructuredKeyImageStress"
{{R5}}  * resource = StructuredKeyImageStress
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/RestWmsi01"
  * resource = RestWmsi01
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/RestWmsi02"
  * resource = RestWmsi02
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/RestWmsi03"
  * resource = RestWmsi03
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/RestWmsi04"
  * resource = RestWmsi04
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/RestWmsi05"
  * resource = RestWmsi05
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/RestWmsi06"
  * resource = RestWmsi06
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/RestWmsi07"
  * resource = RestWmsi07
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/RestWmsi08"
  * resource = RestWmsi08
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/RestWmsi09"
  * resource = RestWmsi09
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/RestWmsi10"
  * resource = RestWmsi10
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/RestWmsi11"
  * resource = RestWmsi11
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/RestWmsi12"
  * resource = RestWmsi12
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/RestWmsi13"
  * resource = RestWmsi13
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/RestWmsi14"
  * resource = RestWmsi14
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/RestWmsi15"
  * resource = RestWmsi15
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/RestWmsi16"
  * resource = RestWmsi16
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/RestWmsi17"
  * resource = RestWmsi17
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/StressWmsi01"
  * resource = StressWmsi01
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/StressWmsi02"
  * resource = StressWmsi02
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/StressWmsi03"
  * resource = StressWmsi03
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/StressWmsi04"
  * resource = StressWmsi04
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/StressWmsi05"
  * resource = StressWmsi05
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/StressWmsi06"
  * resource = StressWmsi06
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/StressWmsi07"
  * resource = StressWmsi07
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/StressWmsi08"
  * resource = StressWmsi08
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/StressWmsi09"
  * resource = StressWmsi09
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/StressWmsi10"
  * resource = StressWmsi10
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/StressWmsi11"
  * resource = StressWmsi11
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/StressWmsi12"
  * resource = StressWmsi12
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/StressWmsi13"
  * resource = StressWmsi13
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/StressWmsi14"
  * resource = StressWmsi14
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/StressWmsi15"
  * resource = StressWmsi15
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/StressWmsi16"
  * resource = StressWmsi16
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/StressWmsi17"
  * resource = StressWmsi17
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Observation/NarrativeFindingsAll"
  * resource = NarrativeFindingsAll
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/ServiceRequest/ComeBackNextYearServiceRequest"
  * resource = ComeBackNextYearServiceRequest
* entry[+]
  * fullUrl = "http://hl7.eu/fhir/imaging-r5/Binary/BinaryStructuredReport"
  * resource = BinaryStructuredReport
