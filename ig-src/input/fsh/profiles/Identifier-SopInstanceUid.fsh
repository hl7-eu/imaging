Profile: SopInstanceUidIdentifierEuImaging
Parent: Identifier
Title: "Identifier: SOP Instance UID"
Description: "Identifier for the DICOM SOP Instance UID of a single SOP Instance."
* insert SetFmmAndStatusRule( 1, draft )
* system = "urn:dicom:uid"
* value 1..1
* type 1..1
* type = MissingDicomTerminology#00080018 // "SOP Instance UID"

// Logical (identifier-based) reference to a DICOM SOP Instance: the SOP Instance UID identifier is required.
// The reference target is left to the caller, as the R4 and R5 targets differ.
// The explicit identifier.type pattern allows value-based slicing on identifier.type without resolving the reference.
RuleSet: ImagingInstanceEuImagingReference( path )
* {path}
  * identifier 1..1
  * identifier only SopInstanceUidIdentifierEuImaging
  * identifier.type = MissingDicomTerminology#00080018 "SOP Instance UID"
