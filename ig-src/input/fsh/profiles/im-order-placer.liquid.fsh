RuleSet: ImagingOrderCommonRules
* category 1..*
  * insert SliceElement( #value, $this )
* category contains imaging 1..1
* category[imaging] = $sct#363679005 // "Imaging"

{{R4}}* supportingInfo.extension contains
{{R4}}    http://hl7.org/fhir/5.0/StructureDefinition/extension-ServiceRequest.supportingInfo named codeableConcept 0..*
{{R5}}* supportingInfo 0..*
{{R5}}  * insert SliceElement( #value, $this )
{{R5}}* supportingInfo contains pregnancy 0..1
{{R5}}* supportingInfo[pregnancy] from http://hl7.org/fhir/uv/ips/ValueSet/pregnancy-status-uv-ips
{{R4}}* extension contains http://hl7.org/fhir/5.0/StructureDefinition/extension-ServiceRequest.reason named reason 0..*
{{R4}}* extension[reason].extension 1..*

Profile: ServiceRequestPlacerOrderEuImaging
Parent: $EuServiceRequest
Title: "ServiceRequest: Imaging Placer Order"
Description: """
The request for imaging placed by the requester. It carries the requester's clinical question or reason,
requester, order date, and requested orderable, which may be generic. Imaging Service Requests reference
the placer orders they fulfil. The requested body site may be recorded when known.
"""
* insert SetFmmAndStatusRule( 1, draft )
* insert ImagingOrderCommonRules

* identifier
  * insert SliceElement( #value, type )
* identifier contains placerOrder 0..1 and fillerOrder 0..1 and accessionNumber 0..0
* identifier[placerOrder] ^short = "Placer Order ID"
* identifier[placerOrder].type 1..1
* identifier[placerOrder].type = $v2-0203#PLAC
* identifier[placerOrder].system 1..1
* identifier[placerOrder].value 1..1
* identifier[fillerOrder] ^short = "Filler Order ID, when known"
* identifier[fillerOrder].type 1..1
* identifier[fillerOrder].type = $v2-0203#FILL
* identifier[fillerOrder].system 1..1
* identifier[fillerOrder].value 1..1
* identifier[accessionNumber].type = $v2-0203#ACSN

* code ^short = "Requested orderable"
* code from ProcedureEuImagingTypeSnomed (example)

Mapping: DicomToServiceRequestPlacerOrderEuImaging
Source: ServiceRequestPlacerOrderEuImaging
Target: "http://nema.org/dicom"
Title: "Mapping from DICOM to Imaging Placer Order"
Description: "Mapping from DICOM to Imaging Placer Order."
{{R }}* identifier[placerOrder] -> "PlacerOrderNumberImagingServiceRequest (0040,2016)"
{{R }}* identifier[fillerOrder] -> "FillerOrderNumberImagingServiceRequest (0040,2017)"
{{R }}* subject -> "(0010/*)"
{{R }}* requester -> "RequestingPhysician (0032,1032)"
{{R4}}* extension[reason].extension[concept].valueCodeableConcept.text -> "ReasonForTheRequestedProcedure (0040,1002)"
{{R5}}* reason.concept.text -> "ReasonForTheRequestedProcedure (0040,1002)"
{{R4}}* extension[reason].extension[concept].valueCodeableConcept -> "ReasonForTheRequestedProcedure (0040,100A)"
{{R5}}* reason.concept -> "ReasonForTheRequestedProcedure (0040,100A)"
