This profile represents an imaging acquisition as a Procedure, corresponding to a
DICOM Performed Procedure Step. It supports recording the procedure and its
performers, including the imaging device.

`Procedure.code` requires at least one coding from the allowed imaging
procedure type ValueSet; text alone is not sufficient. Additional codings from
SNOMED CT, LOINC, or other code systems may also be included. See the coding
guidance below.
