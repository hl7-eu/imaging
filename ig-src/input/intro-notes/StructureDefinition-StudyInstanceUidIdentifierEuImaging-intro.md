This profile represents a DICOM Study Instance UID as a FHIR `Identifier`. It fixes
the identifier system to `urn:dicom:uid`, requires a value and type, and fixes the
type to DICOM element `0020,000D` (Study Instance UID).

The identifier identifies an imaging study, not an imaging order. It is used where
the guide links to an ImagingStudy by identifier rather than by resource reference.
