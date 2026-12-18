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
{{R4}}* code.text = "MRI of both feet"
{{R5}}* code.concept.text = "MRI of both feet"
