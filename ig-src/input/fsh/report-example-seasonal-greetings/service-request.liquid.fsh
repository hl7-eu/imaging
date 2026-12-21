{{R4}}Instance: SeasonalImagingServiceRequest
{{R4}}InstanceOf: ImagingServiceRequestEuImaging
{{R4}}Title: "ServiceRequest: seasonal greeting imaging demonstration"
{{R4}}Description: "Fictional non-clinical ImagingServiceRequest for the seasonal greeting example."
{{R4}}Usage: #example
{{R4}}* id = "seasonal-imaging-service-request"
{{R4}}* status = #active
{{R4}}* intent = #order
{{R4}}* category[imaging] = $sct#363679005 "Imaging"
{{R4}}* identifier[accessionNumber].type = $v2-0203#ACSN
{{R4}}* identifier[accessionNumber].system = "https://example.org/fhir/seasonal-imaging-report/accessions"
{{R4}}* identifier[accessionNumber].value = "SEASONAL-2026-001"
{{R4}}* subject = Reference(SeasonalDemonstrationPatient)
{{R4}}* requester = Reference(SeasonalAuthor)
{{R4}}* authoredOn = "2026-12-18"
{{R4}}* code.text = "Synthetic seasonal imaging interoperability demonstration"
{{R4}}* extension[reason].extension[concept].valueCodeableConcept.text = "Proud feeling in the chest"
{{R4}}* text.status = #additional
{{R4}}* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\"><p>Fictional active imaging service request for the seasonal greeting demonstration.</p><p>Accession number: SEASONAL-2026-001. Requested procedure: synthetic seasonal imaging interoperability demonstration.</p><p>Fictional clinical reason: proud feeling in the chest.</p><p>This resource is not a clinical order. No patient examination or diagnostic imaging was requested or performed.</p></div>"
