Profile: StudyInstanceUidIdentifierEuImaging
Parent: Identifier
Title: "Identifier: Study Instance UID"
Description: "Identifier for the DICOM Study Instance UID of an ImagingStudy."
* insert SetFmmAndStatusRule( 1, draft )
* system = "urn:dicom:uid"
* value 1..1
* type 1..1
* type
  * coding
    * insert SliceElement( #value, $this )
  * coding contains dcm 1..1
  * coding[dcm] = http://dicom.nema.org/resources/ontology/DCM#110180 "Study Instance UID"

RuleSet: ImagingStudyEuImagingReference( slicename )
* basedOn[{slicename}] only Reference( ImagingStudyEuImaging )
  * identifier 1..1
  * identifier only StudyInstanceUidIdentifierEuImaging
