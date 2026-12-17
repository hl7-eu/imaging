Profile: MedicationAdministrationEuImaging
Parent: MedicationAdministration
Id: MedicationAdministrationEuImaging
Title: "MedicationAdministration: Imaging"
Description: "Medication administered during an imaging procedure, such as contrast media, sedation, or stress agents."
* insert SetFmmAndStatusRule( 1, draft )
* subject only Reference($EuPatient or Group)
* partOf only Reference(ProcedureEuImaging)