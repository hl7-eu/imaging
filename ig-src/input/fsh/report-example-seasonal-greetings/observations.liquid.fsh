{{R4}}Instance: SeasonalProjectFindingsObservation
{{R4}}InstanceOf: ObservationFindingEuImaging
{{R4}}Title: "Observation: Seasonal project findings"
{{R4}}Description: "Nonclinical finding for the fictional seasonal report, represented as an ObservationFindingEuImaging resource."
{{R4}}Usage: #example
{{R4}}* id = "seasonal-project-findings"
{{R4}}* status = #final
{{R4}}* subject = Reference(SeasonalDemonstrationPatient)
{{R4}}* performer = Reference(SeasonalAuthor)
{{R4}}* effectiveDateTime = "2026-12-18"
{{R4}}* partOf = Reference(SeasonalIllustrationProcedure)
{{R4}}* basedOn[ServiceRequestOrderEuImagingaccession] = Reference(SeasonalImagingServiceRequest)
{{R4}}* basedOn[ServiceRequestOrderEuImagingaccession].identifier.type = $v2-0203#ACSN
{{R4}}* basedOn[ServiceRequestOrderEuImagingaccession].identifier.system = "https://example.org/fhir/seasonal-imaging-report/accessions"
{{R4}}* basedOn[ServiceRequestOrderEuImagingaccession].identifier.value = "SEASONAL-2026-001"
{{R4}}* code = $loinc#18782-3 "Radiology Study observation (narrative)"
{{R4}}* valueString = "The heart illustration represents a shared commitment to healthcare. A conceptual network spans European communities; information exchange is developing while fragmentation remains. The synthetic pictures shown in the Imaging Study section are artwork, not diagnostic evidence."
{{R4}}* text.status = #generated
{{R4}}* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\">The heart illustration represents a shared commitment to healthcare. A conceptual network spans European communities; information exchange is developing while fragmentation remains. The synthetic pictures shown in the Imaging Study section are artwork, not diagnostic evidence.</div>"

{{R4}}Instance: SeasonalProjectImpressionObservation
{{R4}}InstanceOf: ObservationFindingEuImaging
{{R4}}Title: "Observation: Seasonal project impression"
{{R4}}Description: "Nonclinical impression for the fictional seasonal report, represented as an ObservationFindingEuImaging resource."
{{R4}}Usage: #example
{{R4}}* id = "seasonal-project-impression"
{{R4}}* status = #final
{{R4}}* subject = Reference(SeasonalDemonstrationPatient)
{{R4}}* performer = Reference(SeasonalAuthor)
{{R4}}* effectiveDateTime = "2026-12-18"
{{R4}}* partOf = Reference(SeasonalIllustrationProcedure)
{{R4}}* basedOn[ServiceRequestOrderEuImagingaccession] = Reference(SeasonalImagingServiceRequest)
{{R4}}* basedOn[ServiceRequestOrderEuImagingaccession].identifier.type = $v2-0203#ACSN
{{R4}}* basedOn[ServiceRequestOrderEuImagingaccession].identifier.system = "https://example.org/fhir/seasonal-imaging-report/accessions"
{{R4}}* basedOn[ServiceRequestOrderEuImagingaccession].identifier.value = "SEASONAL-2026-001"
{{R4}}* code = $loinc#18782-3 "Radiology Study observation (narrative)"
{{R4}}* valueString = "Season's Greetings: Connected in Care. A warm and hopeful message to a European community united by collaboration, shared knowledge and a commitment to better-connected healthcare. This is a metaphorical conclusion, not a clinical impression."
{{R4}}* text.status = #generated
{{R4}}* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\">Season's Greetings: Connected in Care. A warm and hopeful message to a European community united by collaboration, shared knowledge and a commitment to better-connected healthcare. This is a metaphorical conclusion, not a clinical impression.</div>"
