Profile: AccessionNumberIdentifierEuImaging
Parent: Identifier
Title: "Identifier: Accession Number"
Description: "Identifier for an Imaging Order's accession number, scoped by its issuing authority."
* insert SetFmmAndStatusRule( 1, draft )
* system 1..1
* value 1..1
* value ^short = "The unique identifier value within the namespace defined by system"
* value ^definition = "The unique identifier value within the namespace defined by system. For accession numbers, uniqueness within that namespace is intended but may not always be achievable in practice (for example due to legacy conversions, shared accessions, or workflow variations). Consumers should not rely on value alone as a globally unique key."
* type 1..1
* type
  * coding
    * insert SliceElement( #value, $this )
  * coding contains v2-0203-coding 1..1 and dcm 0..1
  * coding[v2-0203-coding] = $v2-0203#ACSN 
  * coding[dcm] = http://dicom.nema.org/resources/ontology/DCM#121022 "Accession Number"

RuleSet: BasedOnServiceRequestOrderEuImagingReference( slicename )
* basedOn[{slicename}] only Reference( ServiceRequestOrderEuImaging )
  * identifier 0..1
  * identifier only AccessionNumberIdentifierEuImaging
