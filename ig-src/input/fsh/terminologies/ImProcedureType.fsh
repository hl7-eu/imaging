ValueSet: ProcedureEuImagingTypeLoinc
Id: im-procedure-type-loinc
Title: "ValueSet: LOINC Radiology Procedure/Orderable Types"
Description: """
LOINC radiology procedure and orderable codes in class RAD, aligned with the
LOINC/RSNA Radiology Playbook.
"""
* insert SetFmmAndStatusRule( 1, draft )
* insert LOINCCopyrightForVS
* ^experimental = false
* include codes from system $loinc where CLASS regex "^RAD$"


/////////////////////////////////////////////////

ValueSet: ProcedureEuImagingTypeSnomed
Id: im-procedure-type
Title: "ValueSet: Imaging Procedure Type"
Description: """
SNOMED CT imaging procedure concepts, including the general Imaging and
Endoscopy concepts and their descendants.

"""
* insert SetFmmAndStatusRule( 1, draft )
* insert SNOMEDCopyrightForVS
* ^experimental = false
* include codes from system $sct where concept is-a #363679005
* include codes from system $sct where concept is-a #423827005


/////////////////////////////////////////////////

ValueSet: ProcedureEuImagingTypeAllowed
Id: im-procedure-type-allowed
Title: "ValueSet: Allowed Imaging Procedure Types"
Description: """
Imaging procedure types defined by the SNOMED CT imaging procedure value set
or by the LOINC radiology procedure/orderable value set.
"""
* insert SetFmmAndStatusRule( 1, draft )
* ^experimental = false
* include codes from valueset ProcedureEuImagingTypeLoinc
* include codes from valueset ProcedureEuImagingTypeSnomed
