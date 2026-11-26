Profile: AdverseEventEuImaging
Parent: AdverseEvent
Title: "AdverseEvent: Imaging Adverse Event"
Description: """This profile represents an adverse event occurring during an imaging procedure. Examples include medication reactions, falls from the examination table, claustrophobia requiring repeated attempts, post-biopsy bleeding, contrast leakage into soft tissue after IV misplacement, and artifacts such as those caused by an aneurysm clip."""
* insert SetFmmAndStatusRule( 1, draft )

* suspectEntity
  * insert SliceElement( #profile, instance )
* suspectEntity contains procedure 0..*
{{R4}}* suspectEntity[procedure].instance only Reference(ProcedureEuImaging)
{{R5}}* suspectEntity[procedure].instanceReference only Reference(ProcedureEuImaging)

{{R4}}* subjectMedicalHistory
{{R4}}  * insert SliceElement( #profile, $this )
{{R4}}* subjectMedicalHistory contains allergy 0..*
{{R4}}* subjectMedicalHistory[allergy] only Reference($EuAllergyIntolerance)

{{R5}}* contributingFactor
{{R5}}  * insert SliceElement( #profile, $this )
{{R5}}* contributingFactor contains allergy 0..*
{{R5}}* contributingFactor[allergy]
{{R5}}  * itemReference only Reference($EuAllergyIntolerance)