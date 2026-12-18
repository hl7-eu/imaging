Instance: ImagingServiceRequestSingleOrder
InstanceOf: ImagingServiceRequestEuImaging
Title: "ServiceRequest: single imaging order"
Description: "One ServiceRequest represents both the Placer Order and Imaging Service Request."
Usage: #example
* status = #active
* intent = #order
* category[imaging] = $sct#363679005
* identifier[accessionNumber].type = $v2-0203#ACSN
* identifier[accessionNumber].system = "http://example.org/myhosptital/accessionsystem"
* identifier[accessionNumber].value = "123456789"
* subject = Reference(PatientSemiStructuredReport)
* requester.type = #Practitioner
* requester.identifier.system = "http://example.org/myhosptital/practitioners"
* requester.identifier.value = "referring-clinician"
* requester.display = "Überweisende ärztliche Fachkraft"
* authoredOn = "2025-04-22"
{{R4}}* code.text = "MRI of both feet"
{{R5}}* code.concept.text = "MRI of both feet"
{{R4}}* extension[reason].extension[concept].valueCodeableConcept.text = "Abklärung anhaltender beidseitiger Fußschmerzen"
{{R5}}* reason[+].concept.text = "Abklärung anhaltender beidseitiger Fußschmerzen"
