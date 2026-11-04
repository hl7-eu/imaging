Profile: ObservationRadiationDoseEuImaging
Parent: $EuObservation
Title: "Observation: Radiation Dose"
Description: "Narrative radiation-dose summary for an imaging procedure."
* insert SetFmmAndStatusRule( 1, draft )

* basedOn
  * insert SliceElement( #type, $this )
* basedOn contains ServiceRequestOrderEuImagingaccession 0..1
* insert BasedOnServiceRequestOrderEuImagingReference( ServiceRequestOrderEuImagingaccession )

// Remove it as it is not and identifier of the Observation
// * identifier 0..*
//   * insert SliceElement( #value, type )
// * identifier contains radiation-sr-instance-uid 0..1
// * identifier[radiation-sr-instance-uid]
//   * type = $dicomOntology#113769 // "Irradiation Event UID"

* partOf 0..* 
* partOf only Reference(  ProcedureEuImaging )

// derivedFrom is sliced on the identifier type, so logical (identifier-only) references are supported and
// no reference has to be resolved. Other references are allowed (open slicing) and match no slice.
// In R4, derivedFrom cannot target the Basic-based SrInstanceImagingSelectionEuImaging: dicomSrInstance
// carries the SOP Instance UID only. A resolvable link to the R4 selection may be conveyed with the
// cross-version extension-Observation.derivedFrom (see example CtWorkflowRadiationDose); it is not profiled.
* derivedFrom 0..*
  * insert SliceElement( #value, identifier.type )
* derivedFrom contains study 0..1 and dicomSrInstance 0..*
* insert ImagingStudyEuImagingReference( derivedFrom[study] )
* derivedFrom[study] ^short = "The study the radiation information relates to."
* derivedFrom[study] ^definition = "The imaging study the radiation information relates to, identified by its DICOM Study Instance UID. A literal reference to the ImagingStudy is optional."
* insert ImagingInstanceEuImagingReference( derivedFrom[dicomSrInstance] )
{{R5}}* derivedFrom[dicomSrInstance] only Reference( SrInstanceImagingSelectionEuImaging )
* derivedFrom[dicomSrInstance] ^short = "The DICOM SR document that is the source of the information in this Observation."
{{R5}}* derivedFrom[dicomSrInstance] ^definition = "The DICOM Structured Report (e.g. a Radiation Dose SR) that is the source of the information in this Observation, identified by its DICOM SOP Instance UID. A literal reference to an ImagingSelection selecting the SR instance is optional."
{{R4}}* derivedFrom[dicomSrInstance] ^definition = "The DICOM Structured Report (e.g. a Radiation Dose SR) that is the source of the information in this Observation, identified by its DICOM SOP Instance UID. In R4 only the identifier is conveyed; a link to the selection may be added with the cross-version derivedFrom extension."

* code from ImEUValueSetAllSnomedLoinc (preferred)
  * insert SliceCodeableConceptWithRequiredCode( radiation-dose, $loinc, #73569-6 )
  
* subject 1..1
* subject only Reference( $EuPatient )

// value
* value[x] 1..1 
* value[x] only string
* valueString ^short = "Dose Summary text."
* valueString ^comment = "Textual representation of the dose summary based computed by the Dose Management system. Based on a locally defined template, definition of which is out of scope of this IG."

// Performing irradiation device
* device 
* device only Reference(DeviceEuImaging)
* device ^short = "Irradiating modality"

// // dose measurements
// * component
//   * insert SliceElement( #value, code )
// * component contains 
//     doseAreaProductTotal 0..* and fluorDoseAreaProductTotal 0..* and doseAreaProduct 0..* and
//     CTDoseLengthProductTotal 0..* and DLP 0..* and DLPAlertValue 0..* and AccumulatedDLPForwardEstimate 0..* and DLPNotificationValue 0..* and DLPForwardEstimate 0..* and CRDoseLengthProductSubTotal 0..* and
//     CTEffectiveDoseTotal 0..* and EffectiveDose 0..*

// * component[doseAreaProductTotal]
//   * code = $dcm#113722 // "Dose Area Product Total"
//   * value[x] only Quantity
//   * valueQuantity from GraySquareUnitsEuImaging
// * component[fluorDoseAreaProductTotal]
//   * code = $dcm#113726 // "Fluoro Dose Area Product Total"
//   * value[x] only Quantity
//   * valueQuantity from GraySquareUnitsEuImaging
// * component[doseAreaProduct]
//   * code = $dcm#122130 // "Dose Area Product"
//   * value[x] only Quantity
//   * valueQuantity from GraySquareUnitsEuImaging

// * component[CTDoseLengthProductTotal]
//   * code = $dcm#113813 // "CT Dose Length Product Total"
//   * value[x] only Quantity
//   * valueQuantity from DoseLengthUnitsEuImaging
// * component[DLP]
//   * code = $dcm#113838 // "DLP"
//   * value[x] only Quantity
//   * valueQuantity from DoseLengthUnitsEuImaging
// * component[DLPAlertValue]
//   * code = $dcm#113903 // "DLP Alert Value"
//   * value[x] only Quantity
//   * valueQuantity from DoseLengthUnitsEuImaging
// * component[AccumulatedDLPForwardEstimate]  
//   * code = $dcm#113905 // "Accumulated DLP Forward Estimate"
//   * value[x] only Quantity
//   * valueQuantity from DoseLengthUnitsEuImaging
// * component[DLPNotificationValue]
//   * code = $dcm#113911 // "DLP Notification Value"
//   * value[x] only Quantity
//   * valueQuantity from DoseLengthUnitsEuImaging
// * component[DLPForwardEstimate]
//   * code = $dcm#113913 // "DLP Forward Estimate"
//   * value[x] only Quantity
//   * valueQuantity from DoseLengthUnitsEuImaging
// * component[CRDoseLengthProductSubTotal]
//   * code = $dcm#130745 // "CT Dose Length Product Sub-Total"
//   * value[x] only Quantity
//   * valueQuantity from DoseLengthUnitsEuImaging

// * component[CTEffectiveDoseTotal]
//   * code = $dcm#113814 // "CT Effective Dose Total"
//   * value[x] only Quantity
//   * valueQuantity from EffectiveDoseUnitsEuImaging
// * component[EffectiveDose]
//   * code = $dcm#113839 // "Effective Dose"
//   * value[x] only Quantity
//   * valueQuantity from EffectiveDoseUnitsEuImaging

// ValueSet: EffectiveDoseUnitsEuImaging
// Id: im-effective-dose-units
// Title: "ValueSet: Effective Dose Units"
// Description: "Units for Effective Dose."
// * insert UCUMCopyrightForVS
// * ^experimental = false
// * $ucum#Sv        // Effective Dose
// * $ucum#mSv       // Effective Dose

// ValueSet: DoseLengthUnitsEuImaging
// Id: im-dose-length-units
// Title: "ValueSet: Dose Length Units"
// Description: "Units for Dose Length."
// * ^experimental = false
// * $ucum#mGy.cm // Dose length product

// ValueSet: GraySquareUnitsEuImaging
// Id: im-gray-square-units
// Title: "ValueSet: Gray Square Units"
// Description: "Units for Gray Square."
// * ^experimental = false
// * $ucum#Gy.m2   // Dose area product
// * $ucum#mGy.cm2   // Dose area product