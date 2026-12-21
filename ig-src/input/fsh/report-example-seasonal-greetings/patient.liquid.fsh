{{R4}}Instance: SeasonalDemonstrationPatient
{{R4}}InstanceOf: $EuPatient
{{R4}}Title: "Patient: EU SDO community member"
{{R4}}Description: "Wholly fictional FHIR R4 Patient representing an EU standards development organization community member in this non-clinical demonstration."
{{R4}}Usage: #example
{{R4}}* id = "seasonal-demonstration-patient"
{{R4}}* active = false
{{R4}}* birthDate = "1980-01-01"
{{R4}}* name.text = "EU SDO Community Member (fictional)"
{{R4}}* text.status = #additional
{{R4}}* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\"><p>Fictional placeholder subject representing a member of the European Union standards development organization community. Used only to populate the synthetic seasonal ImagingStudy example. This is not a real person or a clinical record.</p><p>Name: EU SDO Community Member (fictional). Birth date is synthetic.</p></div>"

{{R4}}Instance: SeasonalAuthor
{{R4}}InstanceOf: Practitioner
{{R4}}Title: "Practitioner: seasonal greeting author"
{{R4}}Description: "Personal seasonal greeting author; no organizational endorsement is implied."
{{R4}}Usage: #example
{{R4}}* id = "seasonal-author"
{{R4}}* name
{{R4}}  * family = "van den Heuvel"
{{R4}}  * family.extension[+].url = "http://hl7.org/fhir/StructureDefinition/humanname-own-prefix"
{{R4}}  * family.extension[=].valueString = "van den"
{{R4}}  * given[0] = "Bas"
{{R4}}  * text = "Bas van den Heuvel"
{{R4}}* text.status = #additional
{{R4}}* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\"><p>Author of this personal seasonal greeting.</p><p>Name: Bas van den Heuvel. No organizational endorsement is implied.</p></div>"
