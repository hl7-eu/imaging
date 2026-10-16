This profile represents the imaging procedure reported in an Imaging Report. In DICOM, this corresponds to the Performed Procedure Step (PPS).

The Procedure section of an Imaging Report can describe the procedure type, anatomy, timing, and facility, as well as imaging technique and other details of the examination. This profile requires a procedure `code` from the `ProcedureEuImagingType` value set (extensible). It also supports optional performers, distinguished as healthcare professionals and imaging equipment. Each performer has a required function; the professional reference is constrained to the EU PractitionerRole profile, and the imaging-equipment reference to `DeviceEuImaging`.

These profile constraints identify the procedure and its performers; the broader Procedure-section context does not make every possible examination detail mandatory.

#### Examples

- [Performed CTPA](Procedure-CtWorkflowProcedure.html): the performed contrast-enhanced chest CT, showing both the healthcare-professional and the imaging-device performer.

See the [CT pulmonary angiography](example-ct-pulmonary-angiography.html) scenario for these examples in context. The [Examples](examples.html) page gives an overview of all example scenarios.
