Profile: ObservationFindingEuImaging
Parent: $EuObservation
Title: "Observation: Imaging Finding"
Description: """
This profile represents discrete, structured findings from an imaging procedure. A finding may be included in both the findings and impression sections of an imaging report when it is a significant result. It does not represent the complete report narrative.

When the accession number is known, it SHALL be included as the identifier on the reference to the imaging order. The accession number is optional when it is not available on the referenced order.
"""
* insert SetFmmAndStatusRule( 1, draft )

* identifier
  * insert SliceElement( #value, type )
* identifier contains observationUid 0..1
* identifier[observationUid].type = MissingDicomTerminology#0040A171 // "Observation UID"
* identifier[observationUid] ^short = "DICOM Observation UID"
* identifier[observationUid] ^definition = "Observation UID (DICOM tag 0040,A171) is the tag used in DICOM to identify observations."

* basedOn
  * insert SliceElement( #type, $this )
* basedOn contains ServiceRequestOrderEuImagingaccession 0..*
* insert BasedOnServiceRequestOrderEuImagingReference( ServiceRequestOrderEuImagingaccession )
* basedOn[ServiceRequestOrderEuImagingaccession].identifier 0..1
* obeys eu-imaging-finding-accession

Invariant: eu-imaging-finding-accession
Description: "If a referenced imaging order has an accession number, the reference identifier SHALL match it."
Severity: #error
Expression: "basedOn.all(reference.exists().not() or resolve().ofType(ServiceRequest).identifier.where(type.coding.code = 'ACSN').empty() or (identifier.exists() and identifier.system = resolve().ofType(ServiceRequest).identifier.where(type.coding.code = 'ACSN').system and identifier.value = resolve().ofType(ServiceRequest).identifier.where(type.coding.code = 'ACSN').value))"
  