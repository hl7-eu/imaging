ValueSet: Hl7EuImagingSectionValueSet
Id: valueset-diagnosticreport-notes
Title: "ValueSet: Section codes used to label annotations."
Description: "LOINC section codes identifying the imaging report content to which an annotation applies."
* insert SetFmmAndStatusRule( 1, draft )
* insert LOINCCopyrightForVS
* ^experimental = false
* $loinc#18726-0 "Imaging Study"
* $loinc#55115-0 "Order"
* $loinc#11329-0 "History"
* $loinc#55111-9 "Procedure"
* $loinc#18834-2 "Comparison"
* $loinc#59776-5 "Findings"
// * $loinc#19005-8 "Impression"
* $loinc#18783-1 "Recommendation"
* $loinc#73568-8 "Communication"
