ValueSet: ProcedureEuImagingType
Id: im-procedure-type
Title: "ValueSet: Imaging Procedure Type"
Description: "SNOMED CT codes for imaging procedure types combining the modality and the procedure to be performed."
* insert SetFmmAndStatusRule( 1, draft )
* insert SNOMEDCopyrightForVS
* ^experimental = false
* include codes from system $sct where concept is-a #363679005
* exclude $sct#363679005
* include codes from system $sct where concept is-a #423827005
* exclude $sct#423827005