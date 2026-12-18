Profile: ImagingServiceRequestEuImaging
Parent: $EuServiceRequest
Title: "ServiceRequest: Imaging Service Request"
Description: """
The imaging department's internal request for a protocolled imaging procedure. It carries the Accession
Number and may carry Filler and Placer Order IDs. When it fulfils distinct placer orders, it references
each of them using `basedOn`; a single resource representing both roles need not reference itself.
The relationship between placer orders and Imaging Service Requests can be many-to-many. The protocolled
body site may be recorded when known.
"""
* insert SetFmmAndStatusRule( 1, draft )
* insert ImagingOrderCommonRules

* identifier 1..*
  * insert SliceElement( #value, type )
* identifier contains accessionNumber 1..1 and fillerOrder 0..1 and placerOrder 0..*
* identifier[accessionNumber] only AccessionNumberIdentifierEuImaging
* identifier[accessionNumber].type = $v2-0203#ACSN
* identifier[accessionNumber] ^short = "Accession Number"
* identifier[fillerOrder] ^short = "Filler Order ID"
* identifier[fillerOrder].type 1..1
* identifier[fillerOrder].type = $v2-0203#FILL
* identifier[fillerOrder].system 1..1
* identifier[fillerOrder].value 1..1
* identifier[placerOrder] ^short = "Placer Order ID, when known"
* identifier[placerOrder].type 1..1
* identifier[placerOrder].type = $v2-0203#PLAC
* identifier[placerOrder].system 1..1
* identifier[placerOrder].value 1..1

* basedOn only Reference(ServiceRequestPlacerOrderEuImaging)
* basedOn ^short = "Distinct Placer Orders fulfilled by this request"
* basedOn ^definition = """
The Imaging Service Request SHALL reference each distinct Placer Order it fulfils. An identifier-only
reference may be used when the Placer Order resource is not exchanged. A single ServiceRequest
representing both roles does not need to reference itself. A Placer Order ID carried here and a direct
identifier for the same order must agree.
"""
* basedOn.identifier.type 1..1
* basedOn.identifier.type = $v2-0203#PLAC
* basedOn.identifier.system 1..1
* basedOn.identifier.value 1..1

* intent ^comment = """
Use of `filler-order` identifies a department's request. `order` may be used when one ServiceRequest
represents both the Placer Order and Imaging Service Request.
"""
* code 1..1
* code ^short = "Protocolled requested procedure"
* code from ProcedureEuImagingTypeSnomed (example)

Mapping: DicomToImagingServiceRequestEuImaging
Source: ImagingServiceRequestEuImaging
Target: "http://nema.org/dicom"
Title: "Mapping from DICOM to Imaging Service Request"
Description: "Mapping from DICOM to Imaging Service Request."
{{R }}* identifier[accessionNumber] -> "AccessionNumber (0008,0050)"
{{R }}* identifier[fillerOrder] -> "FillerOrderNumberImagingServiceRequest (0040,2017)"
{{R }}* identifier[placerOrder] -> "PlacerOrderNumberImagingServiceRequest (0040,2016)"
{{R }}* basedOn.identifier -> "PlacerOrderNumberImagingServiceRequest (0040,2016)"
{{R }}* subject -> "(0010/*)"
{{R }}* code -> "RequestedProcedureCodeSequence (0032,1064), RequestedProcedureDescription (0032,1060)"
