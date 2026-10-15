ValueSet:   ImEUValueSetAllSnomedLoinc
Title:	    "ValueSet: All SNOMED CT and LOINC Codes"
Description:   """Includes all codes from SNOMED CT and LOINC."""
* insert SetFmmAndStatusRule( 1, draft )
* ^experimental = false
* include codes from system $loinc
* include codes from system $sct