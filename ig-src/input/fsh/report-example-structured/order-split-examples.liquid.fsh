Instance: PlacerOrderStructured1
InstanceOf: ServiceRequestPlacerOrderEuImaging
Title: "ServiceRequest: first imaging Placer Order"
Description: "A requester asks for cardiac imaging to assess cardiac structure."
Usage: #example
* status = #active
* intent = #order
* category[imaging] = $sct#363679005
* identifier[placerOrder].type = $v2-0203#PLAC
* identifier[placerOrder].system = "http://example.org/myhosptital/placerorders"
* identifier[placerOrder].value = "P-1001"
* identifier[fillerOrder].type = $v2-0203#FILL
* identifier[fillerOrder].system = "http://example.org/myhosptital/fillerorders"
* identifier[fillerOrder].value = "F-1001"
* subject = Reference(PatientStructuredReport)
* requester = Reference(PractitionerRoleStructuredReportAuthor)
* authoredOn = "2025-04-28"
{{R4}}* code.text = "Cardiac imaging"
{{R5}}* code.concept.text = "Cardiac imaging"
{{R4}}* extension[reason].extension[concept].valueCodeableConcept.text = "Assess cardiac structure"
{{R5}}* reason[+].concept.text = "Assess cardiac structure"

Instance: PlacerOrderStructured2
InstanceOf: ServiceRequestPlacerOrderEuImaging
Title: "ServiceRequest: second imaging Placer Order"
Description: "A second request asks for assessment of cardiac function."
Usage: #example
* status = #active
* intent = #order
* category[imaging] = $sct#363679005
* identifier[placerOrder].type = $v2-0203#PLAC
* identifier[placerOrder].system = "http://example.org/myhosptital/placerorders"
* identifier[placerOrder].value = "P-1002"
* subject = Reference(PatientStructuredReport)
* requester = Reference(PractitionerRoleStructuredReportAuthor)
* authoredOn = "2025-04-28"
{{R4}}* code.text = "Cardiac imaging"
{{R5}}* code.concept.text = "Cardiac imaging"
{{R4}}* extension[reason].extension[concept].valueCodeableConcept.text = "Assess cardiac function"
{{R5}}* reason[+].concept.text = "Assess cardiac function"

Instance: ImagingServiceRequestStructured
InstanceOf: ImagingServiceRequestEuImaging
Title: "ServiceRequest: protocolled imaging request"
Description: "One protocolled request fulfils two Placer Orders."
Usage: #example
* status = #active
* intent = #filler-order
* category[imaging] = $sct#363679005
* identifier[accessionNumber].type = $v2-0203#ACSN
* identifier[accessionNumber].system = "http://example.org/myhosptital/accessionsystem"
* identifier[accessionNumber].value = "87654321"
* identifier[fillerOrder].type = $v2-0203#FILL
* identifier[fillerOrder].system = "http://example.org/myhosptital/fillerorders"
* identifier[fillerOrder].value = "F-1001"
* identifier[placerOrder][+].type = $v2-0203#PLAC
* identifier[placerOrder][=].system = "http://example.org/myhosptital/placerorders"
* identifier[placerOrder][=].value = "P-1001"
* identifier[placerOrder][+].type = $v2-0203#PLAC
* identifier[placerOrder][=].system = "http://example.org/myhosptital/placerorders"
* identifier[placerOrder][=].value = "P-1002"
* basedOn[+] = Reference(PlacerOrderStructured1)
* basedOn[=].identifier.type = $v2-0203#PLAC
* basedOn[=].identifier.system = "http://example.org/myhosptital/placerorders"
* basedOn[=].identifier.value = "P-1001"
* basedOn[+] = Reference(PlacerOrderStructured2)
* basedOn[=].identifier.type = $v2-0203#PLAC
* basedOn[=].identifier.system = "http://example.org/myhosptital/placerorders"
* basedOn[=].identifier.value = "P-1002"
* subject = Reference(PatientStructuredReport)
{{R4}}* code.text = "Stress transthoracic echocardiography"
{{R5}}* code.concept.text = "Stress transthoracic echocardiography"

