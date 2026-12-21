{{R4}}Instance: BundleSeasonalGreetings
{{R4}}InstanceOf: Bundle
{{R4}}Title: "Bundle: Season's Greetings"
{{R4}}Description: "FHIR R4 document Bundle for a fictional seasonal demonstration. Deliberately not an HL7 Europe Imaging IG profile-conformance example."
{{R4}}Usage: #example
{{R4}}* id = "seasonal-imaging-document"
{{R4}}* type = #document
{{R4}}* identifier.system = "https://example.org/fhir/seasonal-imaging-report"
{{R4}}* identifier.value = "seasonal-imaging-document-2026"
{{R4}}* timestamp = "2026-12-18T00:00:00Z"

{{R4}}* entry[+].fullUrl = "https://example.org/fhir/Composition/seasonal-imaging-report"
{{R4}}* entry[=].resource = seasonal-imaging-report

{{R4}}* entry[+].fullUrl = "https://example.org/fhir/ImagingStudy/seasonal-imaging-study"
{{R4}}* entry[=].resource = SeasonalImagingStudy

{{R4}}* entry[+].fullUrl = "https://example.org/fhir/Practitioner/seasonal-author"
{{R4}}* entry[=].resource = SeasonalAuthor

{{R4}}* entry[+].fullUrl = "https://example.org/fhir/Patient/seasonal-demonstration-patient"
{{R4}}* entry[=].resource = SeasonalDemonstrationPatient

{{R4}}* entry[+].fullUrl = "https://example.org/fhir/Procedure/seasonal-illustration-procedure"
{{R4}}* entry[=].resource = SeasonalIllustrationProcedure

{{R4}}* entry[+].fullUrl = "https://example.org/fhir/ServiceRequest/seasonal-imaging-service-request"
{{R4}}* entry[=].resource = SeasonalImagingServiceRequest

{{R4}}* entry[+].fullUrl = "https://example.org/fhir/Observation/seasonal-project-findings"
{{R4}}* entry[=].resource = SeasonalProjectFindingsObservation

{{R4}}* entry[+].fullUrl = "https://example.org/fhir/Observation/seasonal-project-impression"
{{R4}}* entry[=].resource = SeasonalProjectImpressionObservation

{{R4}}* entry[+].fullUrl = "https://example.org/fhir/DocumentReference/seasonal-comparison-hl7-europe-lab"
{{R4}}* entry[=].resource = SeasonalComparisonHL7EuropeLab

{{R4}}* entry[+].fullUrl = "https://example.org/fhir/DocumentReference/seasonal-comparison-eu-core"
{{R4}}* entry[=].resource = SeasonalComparisonEUCore

{{R4}}* entry[+].fullUrl = "https://example.org/fhir/DocumentReference/seasonal-comparison-xtehr"
{{R4}}* entry[=].resource = SeasonalComparisonXtEHR

{{R4}}* entry[+].fullUrl = "https://example.org/fhir/DocumentReference/seasonal-comparison-ihe-rad"
{{R4}}* entry[=].resource = SeasonalComparisonIHERAD

{{R4}}* entry[+].fullUrl = "https://example.org/fhir/DocumentReference/seasonal-comparison-hdr"
{{R4}}* entry[=].resource = SeasonalComparisonHDR

{{R4}}* entry[+].fullUrl = "https://example.org/fhir/DocumentReference/seasonal-comparison-eps"
{{R4}}* entry[=].resource = SeasonalComparisonEPS

{{R4}}* entry[+].fullUrl = "https://example.org/fhir/DocumentReference/seasonal-comparison-medication"
{{R4}}* entry[=].resource = SeasonalComparisonMedication

{{R4}}* entry[+].fullUrl = "https://example.org/fhir/DocumentReference/seasonal-comparison-health-data-api"
{{R4}}* entry[=].resource = SeasonalComparisonHealthDataAPI

{{R4}}* entry[+].fullUrl = "https://example.org/fhir/DocumentReference/seasonal-comparison-imaging-api"
{{R4}}* entry[=].resource = SeasonalComparisonImagingAPI

{{R4}}* entry[+].fullUrl = "https://example.org/fhir/DocumentReference/seasonal-comparison-imaging-manifest"
{{R4}}* entry[=].resource = SeasonalComparisonImagingManifest

{{R4}}* entry[+].fullUrl = "https://example.org/fhir/DocumentReference/seasonal-comparison-ihe-idr"
{{R4}}* entry[=].resource = SeasonalComparisonIHEIDR

{{R4}}* entry[+].fullUrl = "https://example.org/fhir/DocumentReference/seasonal-comparison-extensions"
{{R4}}* entry[=].resource = SeasonalComparisonExtensions
