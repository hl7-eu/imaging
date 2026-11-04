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

// Logical (identifier-based) reference to an imaging study: the Study Instance UID identifier is required,
// the literal reference is optional. The explicit identifier.type pattern allows value-based slicing on
// identifier.type without resolving the reference.
RuleSet: ImagingStudyEuImagingReference( path )
* {path} only Reference( ImagingStudyEuImaging )
  * identifier 1..1
  * identifier only StudyInstanceUidIdentifierEuImaging
  * identifier.type = $dcm#110180 "Study Instance UID"
