{{R4}}Instance: SeasonalIllustrationProcedure
{{R4}}InstanceOf: ProcedureEuImaging
{{R4}}Title: "Procedure: synthetic seasonal image generation"
{{R4}}Description: "Completed fictional imaging workflow for the seasonal illustration set; this does not represent a clinical acquisition."
{{R4}}Usage: #example
{{R4}}* id = "seasonal-illustration-procedure"
{{R4}}* status = #completed
{{R4}}* code = $sct#363679005 "Imaging"
{{R4}}* code.text = "Synthetic seasonal image generation (nonclinical)"
{{R4}}* subject = Reference(SeasonalDemonstrationPatient)
{{R4}}* basedOn = Reference(SeasonalImagingServiceRequest)
{{R4}}* performedDateTime = "2026-12-18T00:00:00Z"
{{R4}}* text.status = #additional
{{R4}}* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"en-GB\"><p>Completed fictional workflow: synthetic seasonal image generation, dated 18 December 2026.</p><p>Based on the fictional seasonal ImagingServiceRequest SEASONAL-2026-001.</p><p>This Procedure does not represent a clinical acquisition; no person was scanned and the artwork is not DICOM data.</p></div>"
