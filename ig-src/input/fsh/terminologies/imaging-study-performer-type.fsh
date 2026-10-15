ValueSet:   ImagingStudyEuImagingPerformerTypeVS
Id:	        im-imaging-study-performer-type
Title:	    "ValueSet: Imaging Study Performer Type Value Set"
Description:   """Codes for imaging study series performer functions, including custodian."""
* insert SetFmmAndStatusRule( 1, draft )
* ^experimental = false
* include codes from valueset http://hl7.org/fhir/ValueSet/series-performer-function
* http://terminology.hl7.org/CodeSystem/v3-ParticipationType#CST	"custodian"